#!/bin/bash
# Copy the GMPlayFabParty native source and the Windows Party SDK to windowspc, then build the DLL there
# (the build's post step copies GMPlayFabParty.dll + PartyWin.dll into the extension folder of the synced project).
set -e
cd "$(dirname "$0")/../.."
tar -cf - --exclude='source/playfab_gml/extensions/GMPlayFabParty/source/build' source/playfab_gml/extensions/GMPlayFabParty/source source/playfab_sdk/Microsoft.PlayFab.Party.Cpp.Windows | ssh -o BatchMode=yes windowspc "tar -xf - -C C:/gmx/playfab/src" 2>/dev/null
scp -q tools/test/build_party_win.ps1 windowspc:C:/gmx/playfab/ 2>/dev/null
ssh -o BatchMode=yes windowspc 'powershell -NoProfile -ExecutionPolicy Bypass -File C:\gmx\playfab\build_party_win.ps1' 2>/dev/null
