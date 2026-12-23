# verify_emui8.sh -- 刷完后在手机上核对系统/分区/存储（adb shell sh /data/local/tmp/verify_emui8.sh）
echo "--- 版本"
for p in ro.build.display.id ro.build.version.incremental ro.build.version.release ro.build.version.emui ro.build.version.sdk ro.build.fingerprint ro.product.model ro.board.platform ro.boot.verifiedbootstate ro.boot.flash.locked ro.build.date; do
  echo "$p = $(getprop $p)"
done
echo "--- 分区表（EMUI 8 布局应有 60 个分区：dto dts odm vbmeta recovery_vbmeta trustfirmware teeos sensorhub …）"
ls /dev/block/bootdevice/by-name/ | tr '\n' ' '; echo
echo "分区数 = $(ls /dev/block/bootdevice/by-name/ | wc -l)"
echo "--- 存储"
df -h /data /system /vendor 2>&1 | tail -3
echo "--- 电量"
dumpsys battery | grep -E 'level|USB powered'
echo "--- 外置 SD"
ls -l /storage/sdcard1/dload/ 2>&1 | head -5
