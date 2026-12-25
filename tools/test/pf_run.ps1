# Build the PlayFab demo with Igor (Windows VM) and, with -Run, start it with PLAYFAB_AUTOTEST=1 and collect the
# autotest log. Run inside the desktop session (pf_task.ps1 does that). Igor's cache is wiped every run (a cached
# build ran stale GML).
# -Title: the PlayFab title to test on (else the project's extension option, empty in the repository).
param([string]$Proj = 'C:\gmx\playfab\src\source\playfab_gml\PlayFab.yyp', [switch]$Run, [int]$Seconds = 240, [string]$Title = '')
$ErrorActionPreference = 'Continue'
$work = 'C:\gmx\playfab\work'
$out = "$work\out"
New-Item -ItemType Directory -Force $work, $out | Out-Null
Get-ChildItem $out -File | Remove-Item -Force
$rtRoot = 'C:\ProgramData\GameMakerStudio2\Cache\runtimes'
$rt = (Get-ChildItem $rtRoot -Directory -Filter 'runtime-*' | Sort-Object { [version]($_.Name -replace 'runtime-', '') } -Descending | Select-Object -First 1).FullName
$igor = Join-Path $rt 'bin\igor\windows\x64\Igor.exe'
$runner = Join-Path $rt 'windows\x64\Runner.exe'
$uf = Get-ChildItem "$env:APPDATA\GameMakerStudio2" -Directory | Where-Object { Test-Path (Join-Path $_.FullName 'licence.plist') } | Select-Object -First 1
"runtime: $rt"
Remove-Item -Recurse -Force "$work\cache", "$work\temp", "$work\game.zip" -ErrorAction SilentlyContinue
$bin = "$work\bin"
Remove-Item -Recurse -Force $bin -ErrorAction SilentlyContinue
New-Item -ItemType Directory -Force $bin | Out-Null
Push-Location $work
& $igor -j=8 "--project=$Proj" "--rp=$rt" "--uf=$($uf.FullName)" "--cache=$work\cache" "--temp=$work\temp" "--of=$bin\game.win" "--tf=$work\game.zip" -r=VM -- windows PackageZip *> "$out\igor.log"
Pop-Location
$errs = @(Select-String -Path "$out\igor.log" -Pattern '^Error|: Error|error :|ERROR|Script: .* at line' | ForEach-Object { $_.Line } | Select-Object -Unique)
if (-not (Test-Path "$work\game.zip")) { 'COMPILE FAILED'; $errs | Select-Object -First 80; Get-Content "$out\igor.log" -Tail 25; exit 1 }
'build ok'
$errs | Select-Object -First 20
if (-not $Run) { exit 0 }
Expand-Archive "$work\game.zip" -DestinationPath $bin -Force
$save = Join-Path $env:LOCALAPPDATA 'PlayFab'
Get-ChildItem $save -Filter 'playfab_autotest_*' -ErrorAction SilentlyContinue | Remove-Item -Force
$env:PLAYFAB_AUTOTEST = '1'
if ($Title -ne '') { $env:PLAYFAB_TITLE_ID = $Title }
$p = Start-Process -FilePath $runner -ArgumentList "-game `"$bin\data.win`" -debugoutput `"$out\runner.log`"" -WorkingDirectory $bin -PassThru -RedirectStandardOutput "$out\stdout.txt" -RedirectStandardError "$out\stderr.txt"
if (-not $p.WaitForExit($Seconds * 1000)) { $p.Kill(); 'TIMEOUT' }
"exit code: $($p.ExitCode)"
Get-ChildItem $save -Filter 'playfab_autotest_*' -ErrorAction SilentlyContinue | Copy-Item -Destination $out
if (Test-Path "$out\playfab_autotest_log.txt") { Get-Content "$out\playfab_autotest_log.txt" } else { 'no playfab_autotest_log.txt' }
Select-String -Path "$out\runner.log" -Pattern 'ERROR|exception|Exception|FATAL' | ForEach-Object { $_.Line } | Select-Object -First 40
