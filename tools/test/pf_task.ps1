# Runs pf_run.ps1 (with the given arguments) as a one-time task in the logged-in desktop session; prints its transcript
param([switch]$Run, [string]$Proj = '', [string]$Title = '')
$RunArgs = if ($Run) { "-Run" } else { "" }
if ($Proj -ne '') { $RunArgs += " -Proj '$Proj'" }
if ($Title -match '^[0-9A-Fa-f]+$') { $RunArgs += " -Title $Title" }
$base = 'C:\gmx\playfab'
$log = "$base\task.log"; $done = "$base\task.done"; $cmd = "$base\task.cmd"; $wrap = "$base\task_wrap.ps1"
Remove-Item $log, $done -ErrorAction SilentlyContinue
Set-Content -Path $wrap -Encoding ascii -Value "Start-Transcript -Path `"$log`" -Force | Out-Null`r`n& '$base\pf_run.ps1' $RunArgs`r`nStop-Transcript | Out-Null`r`nSet-Content -Path `"$done`" -Value done"
Set-Content -Path $cmd -Encoding ascii -Value "@echo off`r`npowershell -NoProfile -ExecutionPolicy Bypass -File `"$wrap`""
schtasks /Create /TN gmx_playfab /TR "`"$cmd`"" /SC ONCE /ST 00:00 /RU $env:USERNAME /IT /F | Out-Null
schtasks /Run /TN gmx_playfab | Out-Null
$t0 = Get-Date
while (-not (Test-Path $done) -and ((Get-Date) - $t0).TotalSeconds -lt 900) { Start-Sleep -Seconds 2 }
schtasks /Delete /TN gmx_playfab /F | Out-Null
if (Test-Path $log) { Get-Content $log } else { 'TIMEOUT: no output (is anyone logged on?)' }
