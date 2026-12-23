#!/system/bin/sh
echo "--- partition names (sysfs PARTNAME)"
for i in $(seq 1 46); do
  f=/sys/class/block/mmcblk0p$i/uevent
  if [ -e "$f" ]; then
    pn=$(grep PARTNAME $f 2>/dev/null | cut -d= -f2)
    sz=$(cat /sys/class/block/mmcblk0p$i/size 2>/dev/null)
    echo "p$i $pn $sz"
  fi
done
echo "--- mmcblk perdev_minors"
cat /sys/module/mmcblk/parameters/perdev_minors 2>&1
echo "--- dm names"
cat /sys/block/dm-0/dm/name /sys/block/dm-1/dm/name /sys/block/dm-2/dm/name 2>&1
echo "--- vold state"
getprop init.svc.vold
getprop ro.crypto.state
getprop vold.decrypt
echo "--- sm list-volumes"
sm list-volumes all 2>&1
echo "--- mount cache"
grep -E ' /cache | /data | /system ' /proc/mounts
echo "--- cp/rm applets"
ls -l /system/bin/rm /system/bin/dd /system/bin/newfs_msdos 2>&1
echo "--- md5 toolbox toybox"
md5sum /system/bin/toolbox /system/bin/toybox
echo "--- free space /data"
df /data 2>&1 | tail -1
echo "--- meminfo"
grep -E 'MemTotal|MemFree|MemAvailable|Cached' /proc/meminfo
