$adb = "<PLATFORM_TOOLS>\adb.exe"
"=== 删除坏包 ==="
& $adb shell "rm -f '/sdcard/dload/update_FRD-AL10_all_cn.app'" 2>&1
& $adb shell "rm -rf /sdcard/dload/FRD-AL10_all_cn" 2>&1
"=== 删除后 dload 目录 ==="
& $adb shell "ls -la /sdcard/dload/" 2>&1
"=== UPDATE.APP 尾部（能读到说明没截断）==="
& $adb shell "dd if=/sdcard/dload/UPDATE.APP bs=1048576 skip=2923 count=1 2>/dev/null | strings -n 5 | tail -5"
"=== UPDATE.APP 精确字节数 ==="
& $adb shell "stat -c %s /sdcard/dload/UPDATE.APP" 2>&1
"=== 完整 md5（3GB 要等 1-2 分钟）==="
& $adb shell "md5sum /sdcard/dload/UPDATE.APP" 2>&1
