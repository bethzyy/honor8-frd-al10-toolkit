echo "--- readable (md5sum):"
for b in /system/bin/make_ext4fs /system/bin/newfs_msdos /system/bin/fsck_msdos /system/bin/toolbox /system/bin/toybox /system/bin/sgdisk /system/bin/resize2fs /system/bin/e2fsck /system/bin/preparesd /system/bin/e4defrag /system/bin/sdcard /system/bin/blkid /system/bin/fsck /system/bin/dumpsys /system/bin/vdc /system/bin/vold /system/bin/uncrypt; do
  md5sum $b 2>&1
done
echo "--- ls -l:"
ls -l /system/bin/make_ext4fs /system/bin/newfs_msdos /system/bin/toolbox /system/bin/sgdisk /system/bin/preparesd /system/bin/e4defrag /system/bin/sdcard /system/bin/blkid 2>&1
echo "--- pm install location:"
pm get-install-location 2>&1
echo "--- asec dirs:"
ls -ld /data/app-asec /mnt/asec /mnt/obb /dev/loop* 2>&1
echo "--- vold proc:"
ps -Z | grep -E 'vold|netd|zygote' 2>&1 | head -5
