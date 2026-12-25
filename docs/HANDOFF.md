# Hand-over notes

## Where things are

- **REST extension:**
  - `source/playfab_gml/extensions/PlayFab` (options: Title ID, Endpoint, Request Timeout, Debug Log).
  - Scripts `playfab_core` (hand-written: dispatch, auth, results, timeouts), `playfab_api` and `playfab_legacy`
    (generated), `playfab_tools`.
  - Object `obj_playfab_core`, which receives the HTTP answers.
- **Generator:** `tools/playfab_gen`. Regenerate after Microsoft changes the API (see its README). Never edit the
  generated scripts by hand.
- **Party extension:** `source/playfab_gml/extensions/GMPlayFabParty`.
  - It is made with extgen: edit only `source/spec.gmidl` and `source/src/native/GMPlayFabParty_native.cpp`.
  - `tools/test/sync_party_windowspc.sh` builds the Windows DLL.
  - `tools/test/build_party_mac.sh` builds the macOS dylib. It points the dylib at `@loader_path/PlayFabPartyMac` and
    signs it again.
- **Demo:**
  - The rooms `rm_playfab_*` and the objects `obj_playfab_*`.
  - `obj_demo_overlay` and `scr_demo` (`demo_show`) put the guide line and the answer panel at the top of each screen.
  - `obj_gm_text` shrinks labels that don't fit their button.
- **Self-test:** `obj_playfab_autotest`, in the first room. Its runners are `tools/test/pf_task.ps1` (Windows),
  `run_mac.sh` (Mac) and `sync_*.sh`. These scripts drive two test machines reached by the SSH names `windowspc` and
  `macmini`; change them to your own.
- **Server sample:** `source/playfab_server` (Azure Functions in C#). It reads `PLAYFAB_TITLE_ID` and
  `PLAYFAB_SERVER_SECRET_KEY` from the Function App's settings. It is not compiled or tested in this version.

## Rules kept

- **No secrets in the repository or a build.**
  - The developer secret key comes only from the environment variable `PLAYFAB_SERVER_SECRET_KEY`.
  - The demo's Title ID option is empty: each developer uses their own title.
  - Firebase and Google config files are ignored by git.
- **Callbacks are the queue.** Party events arrive through extgen callbacks; GML has nothing to drain.

## Open

- GMPlayFabParty for Android (2026-12-25): rebuilt, the Java glue regenerated, and `GMPlayFabParty.java` loads
  Microsoft's `libparty.so` first (else PartyInitialize crashes: its JNI_OnLoad never ran). On the Android emulator: 56/8/4.
  Every REST check passes; Party starts, but creating a network fails with 4202 (no region) because the emulator
  can't send UDP. Next: the same APK (`tools/test/build_android.ps1 -AutoTest`) on a real phone.
- Linux and iOS (2026-12-25): built and autotested, 64/0/4 on the Ubuntu VM and the iOS simulator. A real iPhone is
  not tried yet. REST in HTML5: not run yet.
- Microsoft's Party SDK binaries are not in git. `tools/fetch_party_sdk.py` downloads them, at pinned versions with
  hashes checked (README, "Microsoft's Party SDK"). To move to a newer SDK, change the version, URL and hashes there,
  rebuild the native libraries, and run the self-tests again.
- The demo fonts are Arial pictures: change them to a free font (Noto Sans) before a public release.
- The social sign-ins (Apple, Google, Facebook, Game Center) and push notifications need those platform extensions,
  which are not in this project.
