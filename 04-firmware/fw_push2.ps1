# fw_push2.ps1 - push a Huawei UPDATE.APP to the phone the fast way (ext4 first, then cp to /sdcard/dload)
# usage: fw_push2.ps1 -App <full update .app on PC> [-Md5 <expected md5>] [-NoMd5Check]
param(
  [Parameter(Mandatory)] [string] $App,
  [string] $Md5 = '',
  [switch] $NoMd5Check
)
$adb = '<PLATFORM_TOOLS>\adb.exe'
$env:TEMP = '<WORKDIR>\adblog'; $env:TMP = $env:TEMP
[Console]::OutputEncoding = [System.Text.UTF8Encoding]::new($false)
if (-not $Md5) { $Md5 = (Get-FileHash $App -Algorithm MD5).Hash.ToLower() }
"PC md5: $Md5"
"--- prepare dload dir"
& $adb shell "mkdir -p /sdcard/dload; rm -f /sdcard/dload/*; ls -la /sdcard/dload/"
"--- push to /data/local/tmp/UPDATE.APP"
$t0 = Get-Date
& $adb push $App /data/local/tmp/UPDATE.APP
"push took $([int]((Get-Date) - $t0).TotalSeconds)s"
"--- cp to /sdcard/dload/UPDATE.APP"
$t0 = Get-Date
& $adb shell "cp /data/local/tmp/UPDATE.APP /sdcard/dload/UPDATE.APP; sync; rm -f /data/local/tmp/UPDATE.APP; ls -la /sdcard/dload/"
"cp took $([int]((Get-Date) - $t0).TotalSeconds)s"
if (-not $NoMd5Check) {
  "--- phone md5 (2.9GB, 1-2 min)"
  $t0 = Get-Date
  $r = (& $adb shell "md5sum /sdcard/dload/UPDATE.APP" 2>&1 | Out-String)
  "$r"
  "md5 took $([int]((Get-Date) - $t0).TotalSeconds)s"
  if ($r -match $Md5) { "MD5_OK" } else { "MD5_MISMATCH expected $Md5"; exit 1 }
}
& $adb shell "dumpsys battery | grep level"
"PUSH_DONE"
