#!/system/bin/sh
echo "--- labels"
ls -Z /system/bin/make_ext4fs /system/bin/sgdisk /system/bin/blkid /system/bin/fsck_msdos /system/bin/newfs_msdos /system/bin/e2fsck /system/bin/resize2fs /system/bin/vold /system/bin/vdc /system/bin/toolbox /system/bin/mkfs.f2fs /system/bin/fsck.f2fs /system/bin/secdiscard /system/bin/sdcard /system/bin/dumpstate /system/bin/toybox /system/bin/sh /system/bin/logcat 2>&1
echo "--- toolbox"
ls -l /system/bin/toolbox /system/bin/newfs_msdos /system/bin/toybox 2>&1
md5sum /system/bin/toolbox 2>&1
echo "--- sysfs block (name dev size_sectors)"
for b in /sys/class/block/*; do
  n=${b#/sys/class/block/}
  echo "$n $(cat $b/dev 2>&1) $(cat $b/size 2>&1)"
done
echo "--- /dev/block entries (ls may be denied)"
ls /dev/block 2>&1 | tr '\n' ' '
echo
echo "--- vold socket"
ls -lZ /dev/socket/vold 2>&1
echo "--- loop-control"
ls -lZ /dev/loop-control /dev/block/loop0 2>&1
echo "--- id"
id
