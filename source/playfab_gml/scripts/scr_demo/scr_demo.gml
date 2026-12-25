// Demo helpers (not part of the extension): the guide line at the top of each screen, and the panel that shows the
// last answer in plain text instead of a pop-up. obj_demo_overlay draws both.

/// What each demo screen does, in one or two plain sentences.
function demo_guide_text(_room_name) {
	static _guides = {
		rm_playfab_party_init: "GMPlayFab demo: every PlayFab service from GameMaker. Press Start, sign in, then try each area.",
		rm_playfab_login: "Sign in first. Custom ID and Device ID work everywhere with no setup; the others need that platform's account set up in PlayFab.",
		rm_playfab_menu: "Pick an area. Each button calls PlayFab; the answer appears at the top of the screen.",
		rm_playfab_account: "Your PlayFab account: read its info and profile, add a username and password or a contact e-mail, change the display name.",
		rm_playfab_analytics: "Send events to PlayStream (PlayFab's event log). Find them in Game Manager > Data > Data Explorer.",
		rm_playfab_characters: "Characters belong to a player (several per account), each with its own statistics and leaderboards.",
		rm_playfab_characters_data: "Read and write a character's data: key/value pairs saved on PlayFab.",
		rm_playfab_cloud_script: "Run server code. Legacy CloudScript and Azure Functions; the demo title has SimpleEcho, SimpleWelcome and the room-code functions.",
		rm_playfab_content: "Content Delivery: get a download address for a file uploaded in Game Manager > Content.",
		rm_playfab_friends: "Friends: add one by PlayFab ID, username, e-mail or display name, list them, tag them, remove them.",
		rm_playfab_matchmaking: "Matchmaking: join a queue (set up in Game Manager > Multiplayer > Matchmaking), wait for a match, cancel.",
		rm_playfab_matchmaking_by_code: "Play with a friend by room code: one player makes a Party network and gets a code, the other types it to join.",
		rm_playfab_matchmaking_by_invitation: "Invite a friend: they get a push notification with your Party network and join it.",
		rm_playfab_matchmaking_lobbie: "Inside a lobby: see who is in it, then leave.",
		rm_playfab_matchmaking_lobbies: "Lobbies: make one, find open ones, join one, leave.",
		rm_playfab_party_audio: "Party voice: pick microphone and speakers, the voice's bitrate and language, and text to speech.",
		rm_playfab_party_game: "A Party network game: everyone's dot moves in real time. Mute, kick, change volume, send text.",
		rm_playfab_play_stream: "PlayStream: the player's tags and segments (groups of players set up in Game Manager > Players > Segments).",
		rm_playfab_player_data_management: "Player data: saved key/value pairs, statistics and leaderboards. Statistics must exist in Game Manager first.",
		rm_playfab_shared_group_data: "Shared groups: data that several players read and write together (for example a guild's chest).",
		rm_playfab_specific_platform_methods: "Push notifications for Android (Firebase) and iOS: register this device so PlayFab can send it messages.",
		rm_playfab_title_wide: "Title-wide data: settings, news and the server time, the same for every player. Set them in Game Manager > Content.",
		rm_playfab_trading: "Trading between players: not in this demo yet (the playfab_client_*_trade functions exist).",
	};
	return _guides[$ _room_name] ?? "";
}

/// Show an answer in the demo's result panel. _value: a GMPlayFab result struct, any struct, or text.
function demo_show(_value) {
	var _o = obj_demo_overlay;
	if (!instance_exists(_o)) {
		show_debug_message(_value);
		return;
	}
	var _title = "", _ok = true, _body = "";
	if (is_struct(_value) && struct_exists(_value, "success") && struct_exists(_value, "error_name")) {
		_ok = _value.success;
		var _what = string_replace_all(string_replace(_value[$ "name"] ?? "", "playfab_", ""), "_", " ");
		_title = _ok ? $"OK: {_what}" : $"Failed: {_what}";
		if (!_ok)
			_body = $"{_value.error_name}: {_value.error_message}\n";
		if (!is_undefined(_value.data))
			_body += json_stringify(_value.data, true);
	}
	else if (is_struct(_value) || is_array(_value)) {
		_title = "Answer";
		_body = json_stringify(_value, true);
	}
	else {
		_title = "Message";
		_body = string(_value);
	}
	with (_o) {
		result_title = _title;
		result_ok = _ok;
		result_lines = string_split(string_replace_all(_body, "\r", ""), "\n");
		result_scroll = 0;
		result_time = current_time;
	}
	show_debug_message($"{_title}\n{_body}");
}
