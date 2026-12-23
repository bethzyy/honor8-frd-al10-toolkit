# install_apps.ps1 -- 用电脑给刷好的手机批量装 APK（adb install）
#
# EMUI 8 上的一个坑（实测）：手机灭屏/锁屏时 adb install 会报
#   Failure [INSTALL_FAILED_ABORTED: User rejected permissions]
# 不是 APK 的问题 —— 是系统弹不出"允许安装"的确认界面。先把屏幕点亮、解锁再装。
# 另外 -g（自动授予运行时权限）在 EMUI 8 上同样会报这个错，不要加 -g。
#
# 用法：
#   .\install_apps.ps1 -Adb <adb.exe> -ApkDir <放 APK 的目录>
param(
  [string]$Adb = 'adb.exe',
  [string]$ApkDir = "$PSScriptRoot\apk"
)
$ErrorActionPreference = 'Continue'
[Console]::OutputEncoding = [System.Text.UTF8Encoding]::new($false)

# 充电时屏幕常亮 + 点亮 + 解锁（无锁屏密码时 keyevent 82 可直接划开）
& $adb shell "settings put global stay_on_while_plugged_in 3; input keyevent 224; sleep 1; input keyevent 82" | Out-Null

$apks = Get-ChildItem $ApkDir -Filter *.apk | Sort-Object Name
if (-not $apks) { "目录里没有 APK: $ApkDir"; exit 1 }
foreach ($apk in $apks) {
  $t = Get-Date
  $out = (& $adb install -r $apk.FullName 2>&1) -join ' '
  $out = $out -replace 'Performing Streamed Install', ''
  "{0,-40} {1,-10} {2,6:N0}s" -f $apk.Name, ($(if ($out -match 'Success') { 'Success' } else { $out.Trim() })), ((Get-Date) - $t).TotalSeconds
}
"--- 已安装的第三方应用："
& $adb shell "pm list packages -3"
# 装完恢复默认：拔掉 USB 后屏幕按系统超时熄灭
& $adb shell "settings put global stay_on_while_plugged_in 0" | Out-Null
