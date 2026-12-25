#!/bin/bash
# Copy the demo project (and the test scripts) to windowspc:C:\gmx\playfab. Native sources and Android libs stay behind.
set -e
cd "$(dirname "$0")/../.."
ssh -o BatchMode=yes windowspc 'powershell -NoProfile -Command "New-Item -ItemType Directory -Force C:\gmx\playfab\src | Out-Null; Remove-Item -Recurse -Force C:\gmx\playfab\src\source -ErrorAction SilentlyContinue; exit 0"' 2>/dev/null
tar -cf - --exclude='source/playfab_gml/extensions/GMPlayFabParty/source' --exclude='source/playfab_gml/extensions/*/AndroidSource' source/playfab_gml | ssh -o BatchMode=yes windowspc "tar -xf - -C C:/gmx/playfab/src" 2>/dev/null
scp -q tools/test/pf_run.ps1 tools/test/pf_task.ps1 windowspc:C:/gmx/playfab/ 2>/dev/null
echo synced
