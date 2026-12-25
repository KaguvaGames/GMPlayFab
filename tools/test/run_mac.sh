#!/bin/bash
# On the Mac mini: build the PlayFab demo with Igor (VM) and run its autotest in the YoYo runner (started with
# "open", in the logged-in user's session; someone must be logged in). Results in $WORK/out.
#     PLAYFAB_TITLE_ID=<your title> bash tools/test/run_mac.sh [work dir]
# Igor's mac build stops at code signing over SSH (locked keychain), but the game data is made by then.
set -u
REPO="$(cd "$(dirname "$0")/../.." && pwd)"
WORK="${1:-/tmp/gmx_playfab}"
RT=$(ls -d /Users/Shared/GameMakerStudio2/Cache/runtimes/runtime-* | sort -V | tail -1)
IGOR="$RT/bin/igor/osx/arm64/Igor"
UF=$(dirname "$(ls -t "$HOME/Library/Application Support/GameMakerStudio2"/*/licence.plist | head -1)")
BIN="$WORK/bin"; OUT="$WORK/out"
rm -rf "$WORK/cache" "$WORK/temp" "$BIN"; mkdir -p "$BIN" "$OUT"; rm -f "$OUT"/*
echo "runtime: $RT"
cd "$WORK"
"$IGOR" -j=8 "--project=$REPO/source/playfab_gml/PlayFab.yyp" --config=Default "--rp=$RT" "--uf=$UF" \
    "--cache=$WORK/cache" "--temp=$WORK/temp" "--of=$BIN/game.ios" "--tf=$BIN/game.zip" -r=VM -- mac PackageZip > "$OUT/igor.log" 2>&1
DATA="$BIN/assets/game.ios"
if [ ! -f "$DATA" ]; then echo "COMPILE FAILED"; grep -E "Error|error" "$OUT/igor.log" | head -30; tail -15 "$OUT/igor.log"; exit 1; fi
echo "build ok"
cp "$DATA" "$BIN/game.ios"; DATA="$BIN/game.ios"   # the runner needs it beside options.ini and the dylibs
SAVE="$HOME/Library/Application Support/com.yoyogames.macyoyorunner"
rm -f "$SAVE"/playfab_autotest_*
open -n --stdout "$OUT/stdout.txt" --stderr "$OUT/stderr.txt" -a "$RT/mac/YoYo Runner.app" --args -game "$DATA" -playfab_autotest ${PLAYFAB_TITLE_ID:+-playfab_title "$PLAYFAB_TITLE_ID"}
sleep 3
SECS=0
while pgrep -f "game $DATA" > /dev/null && [ $SECS -lt ${PF_SECONDS:-300} ]; do sleep 1; SECS=$((SECS + 1)); done
if pgrep -f "game $DATA" > /dev/null; then pkill -f "game $DATA"; echo "TIMEOUT"; fi
cp "$SAVE"/playfab_autotest_* "$OUT/" 2>/dev/null
if [ -f "$OUT/playfab_autotest_log.txt" ]; then cat "$OUT/playfab_autotest_log.txt"; else echo "NO playfab_autotest_log.txt (did the runner start? is someone logged in?)"; fi
