@echo off
rem Dead Rising co-op: zips the logs of the last 3 game sessions (and the crash report, if there is one) to coop_logs.zip on your Desktop.
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
 "$src = Join-Path '%~dp0' 'coop_probe';" ^
 "$tmp = Join-Path $env:TEMP 'coop_logs'; Remove-Item $tmp -Recurse -Force -ErrorAction SilentlyContinue; New-Item $tmp -ItemType Directory | Out-Null;" ^
 "Get-ChildItem $src -Directory | Sort-Object LastWriteTime -Descending | Select-Object -First 3 | ForEach-Object { $f = Join-Path $_.FullName 'pos.log'; if (Test-Path $f) { Copy-Item $f (Join-Path $tmp ($_.Name + '.log')) } };" ^
 "$c = Join-Path $src 'crash_report.txt'; if (Test-Path $c) { Copy-Item $c $tmp };" ^
 "$out = Join-Path ([Environment]::GetFolderPath('Desktop')) 'coop_logs.zip'; Compress-Archive -Path (Join-Path $tmp '*') -DestinationPath $out -Force;" ^
 "Write-Host ('Saved ' + $out)"
pause
