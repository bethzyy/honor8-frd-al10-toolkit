$adb = "<PLATFORM_TOOLS>\adb.exe"
"=== 当前版本 ==="
& $adb shell getprop ro.build.display.id 2>&1
& $adb shell getprop ro.build.version.emui 2>&1
"=== dload 目录 ==="
& $adb shell "ls -la /sdcard/dload/ 2>&1"
"=== 找日志文件 ==="
& $adb shell "ls -la /sdcard/*.log /sdcard/dload/*.log /sdcard/dload/*.txt /sdcard/HWUserData /sdcard/hw_init /sdcard/.*log* /data/update/log /cache/recovery /mnt/sdcard/.update 2>&1"
"=== 全盘找最近 10 分钟新文件 ==="
& $adb shell "find /sdcard -mmin -10 -type f 2>/dev/null | grep -v -E 'Android/data|\.thumb|DCIM|\.cache' | head -30"
