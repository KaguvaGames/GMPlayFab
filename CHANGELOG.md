# Changelog

## 2.1.0 (2026-12-25)

### GMPlayFabParty

- **Linux.** New `libGMPlayFabParty.so`, built on Ubuntu 22.04 against Microsoft's Party SDK 1.10.17; Microsoft's
  `libParty.so` loads from beside it. Self-test 64 passed, 0 failed, 4 skipped.
- **iOS.** New `GMPlayFabParty.xcframework` (the same C++ core as the other platforms). The game embeds Microsoft's
  `PlayFabParty.xcframework` 1.10.21 through the extension's framework entries. Self-test in the iOS simulator: 64
  passed, 0 failed, 4 skipped.
- **Android.** The libraries are rebuilt from this version's source (arm64-v8a, x86_64), and the Java glue is
  regenerated with extgen: it lacked three functions the library registers (`playfab_party_is_initialized`,
  `playfab_party_extension_finish`, the endpoint-message callback), so the bridge failed to load and every Party call
  failed on Android. `GMPlayFabParty.java` now loads Microsoft's `libparty.so` itself: loaded only as a dependency,
  its JNI_OnLoad never ran and `playfab_party_initialize` crashed. On the Android emulator every REST check passes and
  Party starts; creating a network needs UDP, which the emulator lacks. On a real Pixel 9 everything passes (64/0/4).
- **Real phones.** iPhone 13 and Pixel 9: 64 passed, 0 failed, 4 skipped, with real Party networks.
- **Microsoft's SDK.** `tools/fetch_party_sdk.py` now also fetches the iOS xcframework and puts Linux's `libParty.so`
  beside the extension.

### Tests

- **Phones run the self-test** from the included file `playfab_autotest.txt` (its first line: the title), which the
  test scripts add to the copy they build. The repository never has it.
- New `tools/test/build_android.ps1` (APK signed with the debug key) and `tools/test/ios_sim.sh` (simulator, no
  signing).

## 2.0.0 (2026-12-24)

### Demo

- **Answers on screen.** Each answer shows in plain text at the top of the screen (green: it worked, red: it failed
  and why), instead of a pop-up.
- **A guide line on every screen** says what it does and what it needs on the title.
- **Labels fit their buttons.** A label that is too long is drawn smaller.
- **No title in the demo.** The Title ID option is empty in the repository; put your own title there. The self-test
  takes it from `PLAYFAB_TITLE_ID` or `-playfab_title`.
- **Room-code fix.** Room-code matchmaking reads the Party network descriptor under its current name again.
- **Cleanup.** Removed the Firebase and Google config files of a real project, Apple team IDs, unused extension
  settings and an old packed copy of the project. Test ids are now `com.kaguva.gmplayfab`.

### GMPlayFab (REST)

**New**

- **Generated API.** It is made from Microsoft's API_Specs (commit 21dd4a1, 2026-12-08): 845 calls, JSDoc on each,
  the `PLAYFAB_ERROR_CODE` enum with 961 codes, and `docs/GMPlayFab_reference.md`. Generator:
  `tools/playfab_gen`.
- **Callbacks are always called once.** This covers success, PlayFab errors, local failures, timeouts and
  `playfab_cancel_all()`. A callback never runs inside the call itself.
- **Result struct.** One struct for every call, with an error from `PLAYFAB_ERROR`, and the call returns the same
  negative value when it fails at once.
- **Checks before sending.** Missing required fields are caught before anything is sent.
- **Login stored automatically.** The right auth header is sent per call.
- **New options.** Request Timeout and Debug Log.
- **Integers sent as integers.** Whole numbers no longer go out as `10.0`, which Economy v2 rejects.
- **Fixes in the generated call list.** Three URLs had typos in 1.x:
  - `GetPhotonAuthenticationToken`
  - `ConsumePS5Entitlements`
  - `/Party/RequestPartyService`

**Security**

- `datafiles/playfab_server_secret_key.txt` is removed. The secret is read only from the environment variable
  `PLAYFAB_SERVER_SECRET_KEY`.
- The Azure Functions server (`source/playfab_server/GMPlayFabCredentials.cs`) also had the key written in its code.
  It now reads the app setting `PLAYFAB_SERVER_SECRET_KEY`: set that setting on the Function App. Both keys are
  still in git history, so rotate them.

### GMPlayFabParty

- **Callbacks are the queue.** A worker thread processes Party's state changes, and the callbacks arrive on the next
  frame. `playfab_party_processing_state_changes()` now does nothing (kept so older games compile).
- **Every async call calls its callback**, also when it fails at once.
- **New `PartyExtensionError` enum** (negative values). Calls before init or after cleanup fail with
  `NOT_INITIALIZED` instead of crashing.
- **Buffer sizes are checked** on send and read.
- **New functions.**
  - `playfab_party_is_initialized()`.
  - `playfab_party_set_callback_endpoint_message_received()`.
  - A final hook that shuts Party down at game end.
- **Leave network fixed.** It used to report failure; it now reports success when the device leaves cleanly.
- **macOS.** `libGMPlayFabParty.dylib` (arm64 + x86_64) and `PlayFabPartyMac` are new, and the .yy lists them for
  macOS. `PartyWin.dll` is now copied to Windows builds only.
- **Rebuilt with extgen v1.eadec11.**

### Upgrading a game from 1.x

1. Replace these in the game:
   - the `PlayFab` extension;
   - the scripts `playfab_api`, `playfab_tools` and `GMPlayFabParty_API`;
   - the `GMPlayFabParty` extension folder.
2. Add the new resources:
   - the scripts `playfab_core` and `playfab_legacy`;
   - the object `obj_playfab_core`.
   Register each in the .yyp by hand: copy one entry and change its name. Do not use gm-cli resourcetool.
3. Remove the old secret:
   - Delete `datafiles/playfab_server_secret_key.txt` and its IncludedFiles entry.
   - Rotate the key in Game Manager: every build shipped with it holds it.
   - Dedicated servers then take the new key from `PLAYFAB_SERVER_SECRET_KEY`.
4. Check the old code:
   - Older call shapes and names still work.
   - Code that read `async_load` or the old `__playfab_request` itself must use the callback's result struct instead.
   - Remove calls to `playfab_party_processing_state_changes()` when convenient.
