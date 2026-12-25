# Build GMPlayFabParty.dll on windowspc (run over SSH): C:\gmx\playfab\src is synced by sync_party_windowspc.sh
$ErrorActionPreference = 'Continue'
$env:PATH = "C:\SDKs\tools\cmake-4.5.1-windows-x86_64\bin;C:\SDKs\tools\ninja;$env:PATH"
Set-Location 'C:\gmx\playfab\src\source\playfab_gml\extensions\GMPlayFabParty\source'
cmake --preset win-x64-release 2>&1 | Select-Object -Last 6
cmake --build --preset win-x64-release 2>&1 | Select-String -Pattern 'error|warning C|-> |Build succeeded|FAILED' | Select-Object -First 80
Get-ChildItem ..\*.dll | Select-Object Name, Length, LastWriteTime
