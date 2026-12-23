# 02-recovery —— 自制 recovery 镜像 & BCB

## 为什么需要它

- `fastboot flash misc` 被白名单拒绝，写不了 BCB；
- 恢复模式没有 adb，升级失败时看不到日志；
- 需要一个 **recovery 域（root，能读 SD、能写块设备）的脚本** 来：读内核日志/缓存日志、写 BCB、直接运行升级程序。

## 做法

1. 拆原厂 B171 recovery（`ANDROID!` 头 + gzip 内核 + gzip cpio ramdisk）：`bootimg_extract2.py`；
2. 解包 ramdisk（cpio newc，字节对齐要保留）；
3. 修改 `init.rc`（见 `mkrec7.py`）：
   - 在 `on boot` 里 `start diagsh`；
   - 加 `service diagsh /system/bin/sh /diag.sh`，`seclabel u:r:recovery:s0`（**关键**：init 域不能读 vfat；recovery 域可以）；
4. 放入 `/diag.sh`；
5. 重新 gzip + 按 2048/page 拼 boot image（只写 header + kernel + ramdisk，丢弃原镜像尾部 30 MB 的签名/VRL 尾巴），`fastboot flash recovery`。

## mkrec 演进（一代代踩坑记录）

| 版本 | 做法 | 结果 |
|---|---|---|
| `mkrec.py` ~ `mkrec2.py` | 初版：改 init.rc 加 `copy` 等 init 内置命令 | init 域无 vfat 权限，失败 |
| `mkrec3.py` ~ `mkrec6.py` | 改用 recovery 域 shell 服务；加等 SD、BCB 写入、日志拷贝、循环保护 | 成功拿到 `/cache/recovery/last_hota` 等与 SELinux 日志 |
| `mkrec7.py` | **最终版**：等 SD 挂载 → 拷 patched update-binary → 在 recovery 域运行它（stdout 重定向到 SD 卡）→ 拿完整日志 → 重启 | 刷 B391 成功 |

## BCB

`bcb_hota_sd_update_zip.bin` 是 4096 字节的引导控制块（`command=boot-recovery`，`recovery="recovery\n--update_package=/sdcard/update.zip\n"`），脚本里 `dd ... of=/dev/block/platform/hi_mci.0/by-name/misc bs=4096 count=1` 写入即可。

## 关于 SELinux 的两个坑

- init 域挂载 vfat 后仍无法读取（`avc: denied { search } ... vfat`）→ 必须用 recovery 域；
- recovery 已挂载 /sdcard 时，脚本里再 `mount -t vfat` 会 `Permission denied`（`{ mounton }`）→ 脚本不要重复挂载；要挂 ext4 分区（/cache）可以 `mount -t ext4`。
- vfat 上的文件不能直接 exec（SELinux）→ 先 `cp` 到 `/tmp`（tmpfs）再执行。

## 关于“反复重启”

脚本读 SD 卡标记文件太早（SD 尚未挂载）会误判阶段 → 循环重启。务必先轮询挂载（`[ -f /sdcard/update.zip ]`）+ 次数上限保护（如 `phaseA_count`）。
