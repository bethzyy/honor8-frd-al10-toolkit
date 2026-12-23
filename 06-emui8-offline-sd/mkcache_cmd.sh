#!/bin/bash
# mkcache_cmd.sh -- 做一个"只带 /cache/recovery/command"的 128 MB ext4 cache 镜像
#
# 为什么要这个：原厂 recovery 开机会读 /cache/recovery/command 里的命令。
#   写 "--user_sd_update"  -> 走 recovery 自带的 SD 卡强刷流程（读外置 SD 的 dload/UPDATE.APP）
#   写 "--update_package=/sdcard/xxx.zip" -> 走 HOTA 卡刷流程
# 手机锁定在 Android 下没有 root 写不了 /cache，但 bootloader 解锁后 fastboot 允许刷 cache 分区
# （misc 不在白名单里，所以不能直接 fastboot flash misc）。
#
# 用法（在 WSL 里以 root 运行）：
#   bash mkcache_cmd.sh --user_sd_update /mnt/c/h8img/cache_cmd_sd.img
# 要求：mkfs.ext4 / debugfs (e2fsprogs)。SELinux 标签用 debugfs ea_set 直接写进镜像，
# 不依赖宿主机是否支持 xattr。
set -e
CMD="${1:?用法: mkcache_cmd.sh <命令> <输出镜像>}"
OUT="${2:?用法: mkcache_cmd.sh <命令> <输出镜像>}"
IMG=/tmp/cache_cmd.img
MNT=/mnt/cimg_$$
rm -f "$IMG"
dd if=/dev/zero of="$IMG" bs=1M count=128 status=none
mkfs.ext4 -F -q -b 4096 -O ^64bit,^metadata_csum -L cache -E lazy_itable_init=0,lazy_journal_init=0 "$IMG"
mkdir -p "$MNT"
mount -o loop "$IMG" "$MNT"
mkdir -p "$MNT/recovery"
printf -- '%s\n' "$CMD" > "$MNT/recovery/command"
# 原厂 cache 的属主/权限：system:system 1000:1000，recovery 目录 0771，command 文件 0660
chown 1000:1000 "$MNT/recovery" "$MNT/recovery/command"
chmod 0771 "$MNT/recovery"
chmod 0660 "$MNT/recovery/command"
umount "$MNT"
rmdir "$MNT" 2>/dev/null || true
# SELinux：recovery 里是 enforcing，cache 文件必须带 cache_file 标签，否则 recovery 读不到 command
for p in / /recovery /recovery/command; do
  debugfs -w -R "ea_set $p security.selinux u:object_r:cache_file:s0" "$IMG" 2>&1 | grep -v -i '^debugfs' || true
done
echo "--- verify"
debugfs -R "ls -l /recovery" "$IMG" 2>/dev/null
debugfs -R "cat /recovery/command" "$IMG" 2>/dev/null
e2fsck -fn "$IMG" 2>&1 | tail -2
cp "$IMG" "$OUT"
ls -l "$OUT"
sha256sum "$OUT"
