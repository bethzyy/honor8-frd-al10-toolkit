$adb = "<PLATFORM_TOOLS>\adb.exe"
$app = "<WORKDIR>\UPDATE_B391.app"
"=== 清空 dload 目录，推入 B391 ==="
& $adb shell "rm -rf /sdcard/dload/*" 2>&1
& $adb shell "mkdir -p /sdcard/dload" 2>&1
$t0 = Get-Date
& $adb push $app /sdcard/dload/UPDATE.APP 2>&1
"push took $([math]::Round(((Get-Date) - $t0).TotalSeconds))s"
"=== 手机上的文件 ==="
& $adb shell "ls -la /sdcard/dload/" 2>&1
"=== 校验：手机端 md5（2.7GB 约 1-2 分钟）==="
& $adb shell "md5sum /sdcard/dload/UPDATE.APP" 2>&1
"=== 电脑端 md5 ==="
(Get-FileHash $app -Algorithm MD5).Hash.ToLower()
