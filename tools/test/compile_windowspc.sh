#!/bin/bash
# Sync to windowspc and compile only (no run). Prints the errors.
cd "$(dirname "$0")/../.." && bash tools/test/sync_windowspc.sh >/dev/null && ssh -o BatchMode=yes windowspc 'powershell -NoProfile -ExecutionPolicy Bypass -File C:\gmx\playfab\pf_run.ps1' 2>/dev/null | grep -v "Writing Chunk\|Compressing texture\|Texture Group\|^Stats\|NativeCommandError" | head -${1:-40}
