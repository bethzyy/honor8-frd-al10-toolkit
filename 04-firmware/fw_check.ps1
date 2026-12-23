$adb = "<PLATFORM_TOOLS>\adb.exe"
"=== 机型/地区/运营商 ==="
"product   = " + (& $adb shell getprop ro.product.model 2>&1)
"variant   = " + (& $adb shell getprop ro.product.name 2>&1)
"cust      = " + (& $adb shell getprop ro.product.customize 2>&1)
"custver   = " + (& $adb shell getprop ro.build.version.customization 2>&1)
"region    = " + (& $adb shell getprop ro.product.locale.region 2>&1)
"hw_ver    = " + (& $adb shell getprop ro.boot.hardware 2>&1) + " / " + (& $adb shell getprop ro.hardware 2>&1) + " / " + (& $adb shell getprop ro.product.board.platform 2>&1)
"oemid     = " + (& $adb shell getprop ro.boot.oemid 2>&1)
"cust_name = " + (& $adb shell getprop ro.cust.crt_oem_name 2>&1)
"=== UPDATE.APP 前 16MB 里的关键校验字段 ==="
& $adb shell "dd if=/sdcard/dload/UPDATE.APP bs=1048576 count=16 2>/dev/null | strings -n 6 | grep -iE 'FRD-|AL10|AL00|C00|EMUI|MIN_|VERSION|BOARD| Cust|cust|oem|OMS|omc|hw_ver|platform' | sort -u | head -50"
