# GMPlayFab and GMPlayFabParty

Two GameMaker extensions in one project (`source/playfab_gml/PlayFab.yyp`):

- **GMPlayFab** (`extensions/PlayFab` + `scripts/playfab_core`, `playfab_api`, `playfab_legacy`, `playfab_tools`,
  object `obj_playfab_core`): every call of PlayFab's REST API, in pure GML (HTTP), on every GameMaker platform.
- **GMPlayFabParty** (`extensions/GMPlayFabParty`, script `GMPlayFabParty_API`): PlayFab Party networking, voice and
  text chat, an extgen extension around Microsoft's Party C++ SDK.

The reference for every REST call is [GMPlayFab_reference.md](GMPlayFab_reference.md) (generated). Upgrading from
1.x: [CHANGELOG.md](../CHANGELOG.md).

## Setup

1. Copy the extension, the scripts and `obj_playfab_core` into the game (or import a local package of them).
2. Set the extension option **Title ID**. Optional options: **Endpoint** (default `https://<title>.playfabapi.com`),
   **Request Timeout** (seconds, default 30), **Debug Log** (logs each request and answer, never tokens).
3. No init call is needed: the first call creates the persistent `obj_playfab_core`, which receives the HTTP answers.

**The developer secret key never goes in a game.** Server and Admin calls read it only from the environment variable
`PLAYFAB_SERVER_SECRET_KEY`, which you set on a dedicated server. Without it they fail at once with
`PLAYFAB_ERROR.NO_SECRET_KEY`. Don't put the key in datafiles, in code or in the repository.

## Calling PlayFab

Each call is `playfab_<api>_<call>([request], [callback])`. The request is a struct with PlayFab's field names; the
callback gets one result struct:

```gml
playfab_client_login_with_custom_id({CustomId: "player-123", CreateAccount: true}, function(_r) {
    if (!_r.success) { show_debug_message($"login failed: {_r.error_name} {_r.error_message}"); return; }
    playfab_client_get_user_data({Keys: ["level"]}, function(_r) {
        if (_r.success) show_debug_message(_r.data.Data);
    });
});
```

The callback is **always called exactly once**, and never inside the call itself. Each case:

| what happened | `success` | `error` |
|---|---|---|
| PlayFab answered OK | true | `PLAYFAB_ERROR.NONE` |
| PlayFab answered an error | false | `PLAYFAB_ERROR.API`. `error_code` holds PlayFab's code (`PLAYFAB_ERROR_CODE.*`), `error_name` and `error_message` say what it was |
| not logged in, missing a required field, bad argument, no secret, no title ID | false | `NOT_LOGGED_IN`, `MISSING_ARGUMENT`, `INVALID_ARGUMENT`, `NO_SECRET_KEY`, `NO_TITLE_ID`. These fail at once: the call also returns the same negative value, and the callback runs next frame |
| no answer in time | false | `TIMEOUT` |
| network failure, or an answer that is not JSON | false | `NETWORK`, `INVALID_RESPONSE` |
| `playfab_cancel_all()` | false | `CANCELLED` |

Result fields: `success, error, error_code, error_name, error_message, error_details, data, code, status, http_status,
result` (the raw text), `request_id, name, url`. The call returns the request id (>= 0) or a negative `PLAYFAB_ERROR`.
`playfab_error_name(error)` gives a readable name for logs.

Logins are stored by the library: a successful Client login (`LoginWith*`, `RegisterPlayFabUser`),
`AuthenticateGameServerWithCustomId` or `GetEntityToken` for yourself. Later calls send the right session ticket or
entity token by themselves. The helpers that read it:

- `playfab_is_logged_in()`
- `playfab_get_playfab_id()`
- `playfab_get_entity()`, which gives `{Id, Type}`
- `playfab_get_login_data()`
- `playfab_get_login_data_entity_token()`
- `playfab_logout()`

`playfab_pending_count()` and `playfab_cancel_all()` manage requests in flight.

Whole numbers are sent as integers (GameMaker would write `10.0`, which some PlayFab services reject).

### Older code

1.x call shapes still work: `(required..., optional, on_success, on_failed)`, `(optional, on_success, on_failed)` and
`(on_success, on_failed)`. So do the old names, such as `playfab_client_auth_logout`, and the request constructors
(`new LoginWithCustomIDRequest()`...), from `scripts/playfab_legacy`. `on_success` gets the same result struct
(`result.data` is what it read before).

## GMPlayFabParty

You need a PlayFab login first: Party uses the player's entity ID and entity token.

```gml
playfab_party_initialize(playfab_get_title_id());
var _et = playfab_get_login_data_entity_token();
playfab_party_create_local_user(_et.Entity.Id, _et.EntityToken);
playfab_party_set_callback_create_chat_control_completed(function(_r) { /* _r.success */ });
playfab_party_create_local_chat_control("en-US");

// host: make a network and share _r.serialized_network_descriptor (lobby, matchmaking...)
playfab_party_set_callback_create_new_network(function(_r) { if (_r.success) global.descriptor = _r.serialized_network_descriptor; });
playfab_party_create_new_network(invitation_configuration, network_configuration);

// everyone: connect, authenticate with the invitation id, join chat, make an endpoint for data messages
playfab_party_connect_to_network(descriptor);           // -> set_callback_connect_to_network_completed
playfab_party_network_authenticate_local_user(invite);  // -> set_callback_authenticate_local_user_completed
playfab_party_network_connect_chat_control();           // -> set_callback_connect_chat_control_completed
playfab_party_network_create_endpoint();                // -> set_callback_create_endpoint_completed
```

Rules:

- **Callbacks are the queue.** The extension processes Party's state changes on its own thread (every 10 ms) and
  delivers each event to its callback on the next game frame.
  - `playfab_party_processing_state_changes()` is no longer needed. It still exists (it does nothing) so older games
    compile.
- **Every async call calls its callback**, also when it fails at once. In that case the payload is
  `{success: false, error, error_message, source}`.
- **Errors.**
  - `playfab_party_last_error()` gives the last error; `playfab_party_get_error_message(error)` gives its text.
  - Party's own errors are positive numbers.
  - The extension's own errors are negative, from the `PartyExtensionError` enum: `NOT_INITIALIZED`, `NO_LOCAL_USER`,
    `NO_CHAT_CONTROL`, `NO_NETWORK`, `NO_ENDPOINT`, `NOT_FOUND`, `INVALID_ARGUMENT`.
  - Calls made before `playfab_party_initialize` or after `playfab_party_cleanup` fail with `NOT_INITIALIZED`.
- **Data messages.**
  - `playfab_party_endpoint_send_message(buffer, length, options)` sends a buffer.
  - `playfab_party_set_callback_endpoint_message_received` announces each message that arrives.
  - To read one: `playfab_party_info_message()` gives its size, `playfab_party_read_message(buffer, offset)` copies it,
    and `playfab_party_read_message_done()` takes it off the queue.
  - Sizes are checked: a send length past the buffer, or a read into a buffer that is too small, fails with
    `INVALID_ARGUMENT`.
- **Leaving.** `playfab_party_network_leave_network()` reports success when the device leaves cleanly.
- **Shutting down.** `playfab_party_cleanup()` shuts Party down. The game's end also does it (the extension's final
  hook).

### Party platforms

| platform | library | status |
|---|---|---|
| Windows x64 | `GMPlayFabParty.dll` + `PartyWin.dll` | built and autotested (windowspc) |
| macOS (arm64 + x86_64) | `libGMPlayFabParty.dylib` + `PlayFabPartyMac` (the framework's binary, loaded from beside the dylib) | built and autotested (Mac mini, YoYo runner) |
| Android (arm64-v8a, x86_64) | `AndroidSource` + Microsoft's Party AAR and `libparty.so` (loaded from Java first: see `GMPlayFabParty.java`) | rebuilt; on the emulator it starts, makes the local user and chat control; creating a network fails there (no UDP in the emulator, Party error 4202): needs a real phone |
| Linux x64 | `libGMPlayFabParty.so` (built on Ubuntu 22.04) + `libParty.so` beside it | built and autotested (Ubuntu VM) |
| iOS | `GMPlayFabParty.xcframework` (static, native flavour) + Microsoft's `PlayFabParty.xcframework` (embedded) | built and autotested (iOS simulator); no real iPhone yet |
| Xbox, PlayStation, Switch | Party for consoles comes through each platform's own SDK | not here |
| HTML5 | no Party SDK | — |

`__GMPlayFabParty_is_available()` tells a game whether the library loaded on this platform.

## Tests

`obj_playfab_autotest` runs every feature without anyone at the machine and writes `playfab_autotest_log.txt` to the
save folder.

- **Turn it on:** with the environment variable `PLAYFAB_AUTOTEST=1`, or the command-line parameter
  `-playfab_autotest`.
- **Pick the title:** `PLAYFAB_TITLE_ID=<id>` or `-playfab_title <id>`. The repository leaves the Title ID option
  empty.
- **Where to put it:** it must be placed in the first room.
- **REST checks:**
  - Errors before login.
  - Login, player data, title data, statistics, leaderboard, CloudScript `SimpleEcho`, economy, matchmaking, lobby,
    token refresh.
  - A visit to every demo room, with screenshots.
- **Party checks:** before init, init, local user, chat control, create network, connect, authenticate, chat, endpoint,
  send, leave, cleanup.
- **Pass rule:** every callback must be called exactly once.

The scripts in `tools/test` run it:

- `sync_windowspc.sh` then `ssh windowspc ... pf_task.ps1 -Run`: Windows, as a task in the logged-in session.
- `sync_mac.sh` then `run_mac.sh` on the Mac.
- `sync_party_windowspc.sh` builds the Windows DLL; `build_party_mac.sh` builds the Mac dylib.
