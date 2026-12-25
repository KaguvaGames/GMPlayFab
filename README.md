# GMPlayFab

[PlayFab](https://playfab.com) for GameMaker: every call of PlayFab's REST API, plus PlayFab Party voice and chat.

- **GMPlayFab:** all 845 REST calls, in plain GML over `http_request`, on every platform GameMaker exports to. That
  covers login, player data, statistics and leaderboards, CloudScript and Azure Functions, economy, friends, groups,
  lobbies, matchmaking, analytics and more. Functions start with `playfab_`.
  - Every callback is called exactly once: on success, on a PlayFab error, on a local mistake, on a timeout and on
    cancel.
  - One result struct for every call, with readable errors.
  - The login is stored for you.
- **GMPlayFabParty:** Microsoft's PlayFab Party (networks, voice chat, text chat, data messages) as a native extension
  for Windows and macOS. Functions start with `playfab_party_`.

```gml
playfab_client_login_with_custom_id({CustomId: "player-123", CreateAccount: true}, function(_r) {
    if (!_r.success) { show_debug_message($"login failed: {_r.error_name} {_r.error_message}"); return; }
    playfab_client_update_user_data({Data: {level: "3"}}, function(_r) {
        show_debug_message(_r.success ? "saved" : _r.error_message);
    });
});
```

- [Guide](docs/GMPlayFab.md): setup, the result struct, errors, Party.
- [Reference](docs/GMPlayFab_reference.md): every call, generated from Microsoft's API specs.
- [Changelog and upgrade steps](CHANGELOG.md).
- [Hand-over notes](docs/HANDOFF.md).

## Microsoft's Party SDK (download it first)

GMPlayFabParty needs Microsoft's PlayFab Party SDK. It comes under Microsoft's own terms, so this repository doesn't
carry it. One command downloads the exact versions the extension was built and tested with, from Microsoft's NuGet
package and the PlayFab/PlayFabParty GitHub releases. It checks every file's SHA-256 hash:

```
python tools/fetch_party_sdk.py                  # all platforms, about 177 MB
python tools/fetch_party_sdk.py --only windows   # or: mac, linux, android, ios
python tools/fetch_party_sdk.py --check          # check what is already in place
```

| Platform | Party SDK version | Goes to |
|---|---|---|
| Windows | 1.10.21 (NuGet) | `source/playfab_sdk/Microsoft.PlayFab.Party.Cpp.Windows`, `PartyWin.dll` beside the extension |
| macOS | 1.10.5 | `source/playfab_sdk/PlayFabPartyMac.framework`, `PlayFabPartyMac` beside the extension |
| Linux | 1.10.17 | `source/playfab_sdk/Microsoft.PlayFab.Party.Cpp.Linux.Release`, `libParty.so` beside the extension |
| Android | 1.10.23 | `source/playfab_sdk/PlayFabParty.Android.Release`, `libparty.so` and the `.aar` in `AndroidSource` |
| iOS | 1.10.21 | `source/playfab_sdk/PlayFabParty.xcframework`, Microsoft's zip as `iOSSourceFromMac/PlayFabParty.zip` |

The REST functions (GMPlayFab) don't use it, but the demo project lists the Party files, so run the script before
building the demo.

## Try the demo

1. Make a free title on [playfab.com](https://playfab.com) (Game Manager). Note its **Title ID**.
2. Open `source/playfab_gml/PlayFab.yyp`. Put the Title ID in the extension options: PlayFab > Title ID.
3. Run it. Press **Start**, sign in with **Custom ID** (no setup needed), then try each area.
   - The top of every screen says what it does.
   - Each answer appears there in plain text: green means it worked, red means it failed and why.

Some areas need setup on your title first: statistics, CloudScript functions, a matchmaking queue, the Economy v2
catalog, Firebase or Apple push. The screen says so when PlayFab answers that something is missing.

**Never put your developer secret key in a game.** Server and Admin calls read it only from the environment variable
`PLAYFAB_SERVER_SECRET_KEY`, set on your own dedicated server.

## Tests

The self-test runs with `PLAYFAB_AUTOTEST=1` or `-playfab_autotest`, and `PLAYFAB_TITLE_ID=<your title>` or
`-playfab_title <id>`. Phones have neither: a test build carries the included file `playfab_autotest.txt` (its first
line is the title), which `tools/test/build_android.ps1 -AutoTest` and `tools/test/ios_sim.sh` add to the copy they
build. It writes `playfab_autotest_log.txt` to the save folder and then quits.

- **Checks without a login:** every error path, such as not logged in, missing fields, wrong arguments, no secret key,
  an unknown title, cancel and timeout.
- **Online checks:** login, player data, title data, statistics, leaderboard, CloudScript, economy, matchmaking,
  lobbies, token refresh, then every demo screen with a screenshot.
- **Party checks:** before start, start, local user, chat control, create, connect, authenticate, chat, endpoint, send,
  leave, cleanup.
- **The rule for every check:** its callback is called exactly once, and never inside the call.

| Where | Result (runtime 2024.14.4.268, VM) |
|---|---|
| Windows 11 (2026-12-24) | 64 passed, 0 failed, 4 skipped |
| macOS, Apple silicon (2026-12-24) | 64 passed, 0 failed, 4 skipped |
| Ubuntu 22.04 libraries, run on Ubuntu 24.04 (2026-12-25) | 64 passed, 0 failed, 4 skipped |
| iOS 27.2 simulator, iPhone 17 (2026-12-25) | 64 passed, 0 failed, 4 skipped |
| Android 15 emulator, arm64 (2026-12-25) | 56 passed, 8 failed, 4 skipped: every REST check passes; Party starts, but the emulator can't send UDP, so creating a network fails (Party error 4202, no region) and the 7 network checks after it fail |
| Real iPhone 13, iOS 27.2 (2026-12-25) | 64 passed, 0 failed, 4 skipped: real Party network created, joined, chat control connected, message sent, left |
| Real Pixel 9, Android (2026-12-25) | 64 passed, 0 failed, 4 skipped: the 8 network checks that fail on the emulator all pass |

Why the 4 checks were skipped:
- Economy v2 inventory and catalog (2 checks): the catalog is not turned on for the test title.
- The matchmaking queue: no queue on the test title.
- A Party message arriving back: a device doesn't receive its own messages, so this needs a second device.

**Never tried:**
- **HTML5:** the REST code is plain GML with no native parts, but it hasn't been run in a browser.
- **Party between two real devices:** no voice or messages between two machines.
- **Social and push sign-ins:** Apple, Google, Facebook and Game Center sign-in, and push notifications.
- **YYC builds.**

## Platforms

| | REST (GMPlayFab) | Party (GMPlayFabParty) |
|---|---|---|
| Windows | tested | tested |
| macOS | tested | tested |
| Linux | tested | tested |
| Android | tested (Pixel 9, emulator) | tested (Pixel 9); networks fail on the emulator (no UDP) |
| iOS | tested (iPhone 13, simulator) | tested (iPhone 13, simulator) |
| HTML5 | plain GML, not run | no Party SDK for browsers |

## Support

GMPlayFab is free, also in games that you sell (see the licence). If it helps your game, you can support Kaguva Games
on Ko-fi: https://ko-fi.com/kaguva. Tips pay for new extensions and test devices. They are never required.

## Licence

Free to use, also in games you sell: put "Uses GMPlayFab by Kaguva Games" in the credits. See [LICENSE](LICENSE) and
[LICENSE-THIRD-PARTY.txt](LICENSE-THIRD-PARTY.txt).

PlayFab and PlayFab Party are trademarks of Microsoft. This project isn't made or approved by Microsoft.
