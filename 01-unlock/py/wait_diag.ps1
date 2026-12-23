[Console]::OutputEncoding = [System.Text.UTF8Encoding]::new($false)
$adb = '<PLATFORM_TOOLS>\adb.exe'
$env:TEMP = $env:TMP = '<WORKDIR>\adblog'
$out = '<WORKDIR>\elev\diag'
New-Item -ItemType Directory -Force -Path $out | Out-Null
"waiting for adb device $(Get-Date -Format 'HH:mm:ss')"
$up = $false
for ($i = 0; $i -lt 120; $i++) {
    Start-Sleep -Seconds 5
    $d = & $adb devices 2>&1 | Select-String 'device$'
    if ($d) { $up = $true; break }
}
if (-not $up) { "TIMEOUT waiting adb $(Get-Date -Format 'HH:mm:ss')"; exit 1 }
"adb up $(Get-Date -Format 'HH:mm:ss')"
$list = & $adb shell "ls /storage/sdcard1/ 2>&1" 2>&1
"--- SD root:"; $list | ForEach-Object { "$_" }
foreach ($f in @('diag_last_hota','diag_last_log','diag_last_log1','diag_last_install','diag_last_recovery_log_upload','diag_last_kmsg')) {
    $remote = "/storage/sdcard1/$f"
    & $adb pull $remote "$out\$f" 2>&1 | ForEach-Object { "$_" } | Out-Null
    $p = "$out\$f"
    if (Test-Path $p) { "PULLED $f ($((Get-Item $p).Length) bytes)" } else { "missing $f" }
}
"done $(Get-Date -Format 'HH:mm:ss')"
