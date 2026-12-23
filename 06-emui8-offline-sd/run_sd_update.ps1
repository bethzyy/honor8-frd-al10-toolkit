# run_sd_update.ps1 -- 不碰 recovery 分区，让原厂 recovery 自己跑"SD 卡强刷"流程
#
# 原理（荣耀8 FRD-AL10，EMUI 5.0 B391 实测）：
#   1. fastboot flash cache <cache_cmd_sd.img>  把 /cache/recovery/command = --user_sd_update 写进 cache 分区
#   2. 开机进 Android 后 adb reboot recovery      原厂 recovery 读到命令 ->
#      install_package("/dload/update_huawei_dload.zip") -> ramdisk 自带的 dload 引擎
#      读外置 SD 卡 /dload/UPDATE.APP -> 校验 -> 迁移分区表 -> 写入 -> 自动重启进新系统
#   和"关机三键"进的是同一个流程（EMUI 5 上三键进的是 recovery 的 SD 升级，不是 EMUI 4.1 的 xloader dload）。
#   整个过程只用了两种已验证安全的操作：fastboot flash cache / adb reboot。
#
# 前提：
#   - bootloader 已解锁（fastboot oem get-bootinfo 显示 unlocked）
#   - 外置 SD 卡根目录 dload/UPDATE.APP 是 OFFLINE_UPDATE 类型（先用 pkgtype.py 确认！ONLINE 包必失败）
#   - 电量 > 50%，USB 一直连着
#
# 用法：
#   .\run_sd_update.ps1 -Adb <adb.exe> -Fastboot <fastboot.exe> -Img <cache_cmd_sd.img> [-Log <日志>]
param(
  [string]$Adb = 'adb.exe',
  [string]$Fastboot = 'fastboot.exe',
  [string]$Img = 'cache_cmd_sd.img',
  [string]$Log = "$PSScriptRoot\run_sd_update.log"
)
$ErrorActionPreference = 'Continue'
[Console]::OutputEncoding = [System.Text.UTF8Encoding]::new($false)
$adb = $Adb
$fb = $Fastboot
function L($s) { $line = ("{0:HH:mm:ss} " -f (Get-Date)) + $s; $line | Tee-Object -FilePath $Log -Append }
"=== run_sd_update start $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')" | Set-Content $Log

$serial = ((& $adb get-serialno 2>$null) -join '').Trim()
if (-not $serial) { L "adb 看不到设备，退出"; exit 1 }
L ("device: " + $serial)
L ("before: " + ((& $adb shell "getprop ro.build.display.id; getprop ro.build.version.release; getprop ro.build.version.emui") -join ' / '))
L ("battery: " + ((& $adb shell "dumpsys battery | grep level") -join ' '))
L ("SD package: " + ((& $adb shell "ls -l /storage/sdcard1/dload/ 2>&1") -join ' | '))

& $adb reboot bootloader
Start-Sleep -Seconds 12
L ("fastboot devices: " + ((& $fb devices 2>$null) -join ' | '))
& $fb flash cache $Img 2>&1 | ForEach-Object { L "flash cache: $_" }
& $fb reboot 2>&1 | ForEach-Object { L "fastboot reboot: $_" }

L "waiting for Android..."
& $adb wait-for-device
$b = ''
for ($i = 0; $i -lt 90; $i++) {
  $b = (& $adb shell "getprop sys.boot_completed" 2>$null) -join ''
  if ($b.Trim() -eq '1') { break }
  Start-Sleep -Seconds 5
}
L ("android boot_completed=" + $b.Trim() + " after " + ($i * 5) + "s")
Start-Sleep -Seconds 5
& $adb reboot recovery
L "adb reboot recovery sent -> 原厂 recovery 开始跑 SD 强刷（离线包约 3 分钟写完，之后首次开机会慢几分钟）"

$gone = $false
for ($i = 0; $i -lt 240; $i++) {
  $d = (& $adb devices) -join ' '
  if ($d -notmatch ($serial + '\s+device')) { $gone = $true; break }
  Start-Sleep -Seconds 2
}
L ("adb gone (recovery reached): " + $gone)
L "waiting for the device to reappear on adb (new system)..."
& $adb wait-for-device
$b = ''
for ($i = 0; $i -lt 360; $i++) {
  $b = (& $adb shell "getprop sys.boot_completed" 2>$null) -join ''
  if ($b.Trim() -eq '1') { break }
  Start-Sleep -Seconds 5
}
L ("boot_completed=" + $b.Trim() + " at " + (Get-Date -Format 'HH:mm:ss'))
L ("AFTER: " + ((& $adb shell "getprop ro.build.display.id; getprop ro.build.version.release; getprop ro.build.version.emui; getprop ro.build.version.sdk; getprop ro.boot.verifiedbootstate") -join ' / '))
