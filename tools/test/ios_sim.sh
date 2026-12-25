#!/bin/bash
# On a Mac: build the PlayFab demo for the iOS SIMULATOR (no signing) and run its autotest there.
#     PLAYFAB_TITLE_ID=<your title> bash tools/test/ios_sim.sh [work dir]
# Needs Xcode, GameMaker (logged in), cmake, and the Party SDK in place (python3 tools/fetch_party_sdk.py --only ios).
# Builds GMPlayFabParty.xcframework, then a COPY of the demo with the included file playfab_autotest.txt (phones have no
# environment or command line), then the app. Never touches a real device: it uses its own simulator and switches it off.
set -u
REPO="$(cd "$(dirname "$0")/../.." && pwd)"
WORK="${1:-/tmp/gmx_playfab_ios}"
SIM_NAME="gmplayfab_autotest_sim"
BUNDLE="com.kaguva.gmplayfab"
N=PlayFab
export PATH="$HOME/tools/bin:$PATH"
RT=$(ls -d /Users/Shared/GameMakerStudio2/Cache/runtimes/runtime-* | sort -V | tail -1)
IGOR="$RT/bin/igor/osx/arm64/Igor"
UF=$(dirname "$(ls -t "$HOME/Library/Application Support/GameMakerStudio2"/*/licence.plist | head -1)")
OUT="$WORK/out"
EXT="$REPO/source/playfab_gml/extensions/GMPlayFabParty"
[ -f "$EXT/iOSSourceFromMac/PlayFabParty.zip" ] || { echo "Party SDK missing: run python3 tools/fetch_party_sdk.py --only ios"; exit 1; }
rm -rf "$WORK"; mkdir -p "$WORK/proj" "$OUT"

echo "== GMPlayFabParty.xcframework"
PS=ios-xcframework-native-release   # config.json: ios mode native (the same C++ core as the desktop)
(cd "$EXT/source" && rm -rf out/_xcbuild_ios "out/build/$PS" && cmake --preset $PS > "$OUT/cmake.log" 2>&1 \
    && cmake --build "out/build/$PS" --config Release --target package_ios_xcframework >> "$OUT/cmake.log" 2>&1) \
    || { echo "XCFRAMEWORK BUILD FAILED"; grep -E "error" "$OUT/cmake.log" | sort -u | head -20; exit 1; }
ls -la "$EXT/iOSSourceFromMac"

echo "== igor ($(basename "$RT"))"
cp -R "$REPO/source/playfab_gml/." "$WORK/proj/"
rm -rf "$WORK/proj/extensions/GMPlayFabParty/source/out"
mkdir -p "$WORK/proj/datafiles"; printf '%s\n' "${PLAYFAB_TITLE_ID:-}" > "$WORK/proj/datafiles/playfab_autotest.txt"
perl -0pi -e 's/"IncludedFiles":\[\],/"IncludedFiles":[{"\$GMIncludedFile":"","%Name":"playfab_autotest.txt","CopyToMask":-1,"filePath":"datafiles","name":"playfab_autotest.txt","resourceType":"GMIncludedFile","resourceVersion":"2.0",},],/' "$WORK/proj/$N.yyp"
grep -q playfab_autotest.txt "$WORK/proj/$N.yyp" || { echo "could not add playfab_autotest.txt to the copy"; exit 1; }
(cd "$WORK" && "$IGOR" -j=4 "--project=$WORK/proj/$N.yyp" --config=Default "--rp=$RT" "--uf=$UF" \
    "--cache=$WORK/cache" "--temp=$WORK/temp" "--of=$WORK/bin/game.ios" "--tf=$WORK/bin/$N.ipa" -r=VM -- ios Package \
    > "$OUT/igor.log" 2>&1)
XP="$WORK/bin/$N"
[ -d "$XP/$N.xcodeproj" ] || { echo "IGOR MADE NO XCODE PROJECT"; grep -iE "error" "$OUT/igor.log" | head -20; exit 1; }
# Igor leaves Fw/ empty when it runs on the Mac itself (the IDE unzips the frameworks when it builds remotely)
for z in "$WORK"/proj/extensions/*/iOSSourceFromMac/*.zip; do unzip -q -o "$z" -d "$XP/Fw"; done
ls "$XP/Fw"

echo "== xcodebuild (simulator, no signing)"
(cd "$XP" && xcodebuild -project "$N.xcodeproj" -scheme "$N" -configuration Release -sdk iphonesimulator \
    -destination "generic/platform=iOS Simulator" -derivedDataPath "$WORK/dd" CODE_SIGNING_ALLOWED=NO \
    IPHONEOS_DEPLOYMENT_TARGET=15.0 build > "$OUT/xcodebuild.log" 2>&1)
APP="$WORK/dd/Build/Products/Release-iphonesimulator/$N.app"
grep -q "BUILD SUCCEEDED" "$OUT/xcodebuild.log" || { echo "XCODEBUILD FAILED"; grep -E "error:|Undefined symbols|referenced from" "$OUT/xcodebuild.log" | sort -u | head -30; exit 1; }
echo "build ok; frameworks in the app: $(ls "$APP/Frameworks" 2>/dev/null | tr '\n' ' ')"

# GameMaker 2024.14's runner has no UIScene support, and iOS 27 stops apps linked with the iOS 27 SDK that lack it.
# For this simulator test only: mark the program as linked with the iOS 18 SDK, then sign it again (ad hoc).
B="$APP/$N"
lipo -info "$B" | grep -q x86_64 && lipo -thin arm64 "$B" -output "$B.thin" && mv "$B.thin" "$B"
vtool -set-build-version 7 15.0 18.0 -replace -output "$B.tmp" "$B" 2>> "$OUT/xcodebuild.log" && mv "$B.tmp" "$B"
codesign -f -s - --deep "$APP" 2>> "$OUT/xcodebuild.log"

echo "== simulator"
UDID=$(xcrun simctl list devices | grep " $SIM_NAME (" | head -1 | sed -E 's/.*\(([0-9A-F-]{36})\).*/\1/')
if [ -z "$UDID" ]; then
    # skip runtimes made for one device only (their id ends in a model, e.g. ...iOS-27-2-iPhone19-4)
    RUNTIME=$(xcrun simctl list runtimes | grep -E "^iOS " | grep -v unavailable | sed -E 's/.* - (com\.apple\.[^ ]+).*/\1/' \
        | grep -E "SimRuntime\.iOS-[0-9-]+$" | tail -1)
    # the newest runtime refuses older models: try the newest plain iPhone first
    for M in 19 18 17 16 15; do
        TYPE=$(xcrun simctl list devicetypes | grep -E "^iPhone $M \(" | head -1 | sed -E 's/.*\((com\.apple\.[^)]+)\).*/\1/')
        [ -n "$TYPE" ] && UDID=$(xcrun simctl create "$SIM_NAME" "$TYPE" "$RUNTIME" 2>/dev/null) && break
    done
    [ -n "$UDID" ] || { echo "COULD NOT CREATE A SIMULATOR for $RUNTIME"; exit 1; }
    echo "created $SIM_NAME $UDID ($TYPE, $RUNTIME)"
fi
xcrun simctl boot "$UDID" 2>/dev/null
xcrun simctl bootstatus "$UDID" -b > /dev/null 2>&1
xcrun simctl uninstall "$UDID" "$BUNDLE" 2>/dev/null
xcrun simctl install "$UDID" "$APP" || { echo "INSTALL FAILED"; xcrun simctl shutdown "$UDID"; exit 1; }
xcrun simctl privacy "$UDID" grant microphone "$BUNDLE" 2>/dev/null
xcrun simctl launch --console-pty "$UDID" "$BUNDLE" > "$OUT/console.log" 2>&1 &
LPID=$!

echo "== waiting for the autotest"
DATA=""; LOG=""; SECS=0
while [ $SECS -lt ${PF_SECONDS:-420} ]; do
    sleep 3; SECS=$((SECS + 3))
    [ -z "$DATA" ] && DATA=$(xcrun simctl get_app_container "$UDID" "$BUNDLE" data 2>/dev/null)
    [ -n "$DATA" ] && LOG=$(find "$DATA" -name "playfab_autotest_log.txt" 2>/dev/null | head -1)
    if [ -n "$LOG" ] && grep -q "AUTOTEST RESULT:" "$LOG"; then break; fi
done
xcrun simctl terminate "$UDID" "$BUNDLE" 2>/dev/null
kill $LPID 2>/dev/null
if [ -n "$LOG" ]; then cp "$(dirname "$LOG")"/playfab_autotest_* "$OUT/" 2>/dev/null; cat "$LOG"; else echo "NO playfab_autotest_log.txt after ${SECS}s"; grep -iE "error|exception|crash|party" "$OUT/console.log" | head -20; fi
xcrun simctl shutdown "$UDID" 2>/dev/null
echo "output: $OUT"
