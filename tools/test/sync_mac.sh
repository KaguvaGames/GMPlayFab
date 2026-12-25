#!/bin/bash
# Copy the repo's demo project and tools to macmini:~/Github/PlayFab (no git there; big Android/Linux SDKs stay behind)
set -e
cd "$(dirname "$0")/../.."
ssh -o BatchMode=yes macmini 'mkdir -p ~/Github/PlayFab && rm -rf ~/Github/PlayFab/source/playfab_gml ~/Github/PlayFab/tools' 2>/dev/null
tar -cf - --exclude='source/playfab_gml/extensions/*/AndroidSource' --exclude='tools/test/out_*' source/playfab_gml tools | ssh -o BatchMode=yes macmini 'tar -xf - -C ~/Github/PlayFab' 2>/dev/null
echo synced
