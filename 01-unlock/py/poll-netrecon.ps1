param([int]$Seconds = 480, [int]$Interval = 5)
[Console]::OutputEncoding = [System.Text.UTF8Encoding]::new($false)
$adb = '<PLATFORM_TOOLS>\adb.exe'
$tmp = '<WORKDIR>\adblog'
$env:TEMP = $tmp; $env:TMP = $tmp
$t0 = Get-Date
while (((Get-Date) - $t0).TotalSeconds -lt $Seconds) {
  $o = (& $adb shell "getprop sys.netrecon; getprop sys.netrecon.tcp; getprop sys.netrecon.out; getprop init.svc.wpa_supplicant; getprop init.svc.dhcpcd_wlan0" 2>$null) -join ' | '
  "{0}  {1}" -f (Get-Date -Format 'HH:mm:ss'), $o
  if ($o -match 'uid0') { "PAYLOAD RAN AS ROOT"; break }
  Start-Sleep -Seconds $Interval
}
"poll finished"
