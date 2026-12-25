#!/bin/bash
# Copy the GMPlayFabParty native source and the macOS Party framework to the Mac mini, build the universal dylib there
# with its user-local cmake (Unix Makefiles: no ninja there), then copy libGMPlayFabParty.dylib + PlayFabPartyMac back
# into the repo's extension folder.
set -e
cd "$(dirname "$0")/../.."
EXT=source/playfab_gml/extensions/GMPlayFabParty
tar -cf - --exclude="$EXT/source/out" --exclude="$EXT/source/build" "$EXT/source" source/playfab_sdk/PlayFabPartyMac.framework \
  | ssh -o BatchMode=yes macmini 'mkdir -p ~/Github/PlayFab && tar -xf - -C ~/Github/PlayFab'
ssh -o BatchMode=yes macmini 'bash -s' <<'REMOTE'
set -e
CMAKE=~/tools/cmake-4.5.1-macos-universal/CMake.app/Contents/bin/cmake
SRC=~/Github/PlayFab/source/playfab_gml/extensions/GMPlayFabParty/source
B=$SRC/out/build/macos-release-make
"$CMAKE" -S "$SRC" -B "$B" -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Release -DCMAKE_OSX_DEPLOYMENT_TARGET=11.0 \
  "-DCMAKE_OSX_ARCHITECTURES=arm64;x86_64" -DEXT_OUTPUT_DIR=../ -DCMAKE_CXX_STANDARD=17 -DCMAKE_POSITION_INDEPENDENT_CODE=ON >/dev/null
"$CMAKE" --build "$B" -j 8 2>&1 | grep -E "error|warning: unused|Linking|Built target" | head -40
cd "$SRC/.."
# GameMaker copies extension files flat into the app's Resources: load PlayFabPartyMac from beside the dylib
install_name_tool -change "@rpath/PlayFabPartyMac.framework/Versions/A/PlayFabPartyMac" "@loader_path/PlayFabPartyMac" libGMPlayFabParty.dylib
codesign --force --sign - libGMPlayFabParty.dylib
ls -la *.dylib PlayFabPartyMac 2>/dev/null
otool -L libGMPlayFabParty.dylib | head -8
lipo -info libGMPlayFabParty.dylib
REMOTE
mkdir -p "$EXT"
scp -q "macmini:Github/PlayFab/$EXT/libGMPlayFabParty.dylib" "macmini:Github/PlayFab/$EXT/PlayFabPartyMac" "$EXT/"
echo copied
