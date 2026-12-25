/// Unattended test of GMPlayFab (and GMPlayFabParty where it runs). Only with the environment variable
/// PLAYFAB_AUTOTEST=1 (or the command-line flag -playfab_autotest): it runs every check below in order, visits the demo rooms and saves a screenshot of each,
/// writes playfab_autotest_log.txt to the save folder (prefixed: Mac runs of every extension share one), then quits. tools/test/pf_run.ps1 (Windows) and run_mac.sh run it.
///
/// PASS / FAIL are the library's promises (errors, callbacks called exactly once, never inside the call, login kept).
/// SKIP is a check that needs something set up on the title (a CloudScript function, Economy v2, a queue): its
/// line says what PlayFab answered. The test title may be shared with real games: tests only read, write the test
/// player's own data, and delete what they make.
///
/// The title: the extension option "Title ID", or PLAYFAB_TITLE_ID / -playfab_title <id> (the repository leaves the
/// option empty, so each developer tests on their own title).
var _on = environment_get_variable("PLAYFAB_AUTOTEST") != "";
var _title = environment_get_variable("PLAYFAB_TITLE_ID");
for (var i = 1; i < parameter_count(); i++) {
	if (parameter_string(i) == "-playfab_autotest") _on = true;// the Mac's "open" passes no environment
	if (parameter_string(i) == "-playfab_title" && i + 1 < parameter_count()) _title = parameter_string(i + 1);
}
// Phones have neither: a test build may carry the included file playfab_autotest.txt (its first line: the title,
// or empty for the extension option). The repository never has it; tools/test adds it to the copy it builds.
if (!_on && file_exists("playfab_autotest.txt")) {
	var _f = file_text_open_read("playfab_autotest.txt");
	if (_f >= 0) {
		_on = true;
		if (!file_text_eof(_f)) _title = string_trim(file_text_read_string(_f));
		file_text_close(_f);
	}
}
if (!_on) {
	instance_destroy();
	exit;
}
test_title = _title;	// "" = the extension option
playfab_set_title_id(test_title);
if (instance_number(obj_playfab_autotest) > 1) {
	instance_destroy();
	exit;
}
persistent = true;
lines = [];
passes = 0; fails = 0; skips = 0;
custom_id = "gmext_autotest_" + string_lower(os_type == os_macosx ? "mac" : (os_type == os_windows ? "windows" : string(os_type)));
counters = {};		// callback name -> times called (this step)
in_call = false;	// true while a PlayFab function runs: a callback then would be synchronous
step_i = -1;
step_done = true;
settle = 0;			// frames to wait after a step finishes, to catch a second callback
step_t0 = current_time;
shot_name = "";
memo = {};			// values steps hand to later steps

function log(_s) {
	array_push(lines, _s);
	show_debug_message("[autotest] " + _s);
}
function pass(_name) { passes++; log("PASS " + _name); }
function fail(_name, _why) { fails++; log("FAIL " + _name + ": " + _why); }
function skip(_name, _why) { skips++; log("SKIP " + _name + ": " + _why); }
function check(_cond, _name, _why = "") { if (_cond) pass(_name); else fail(_name, _why); return _cond; }
function finish(_frames = 20) { step_done = true; settle = _frames; }
function why(_r) { return is_struct(_r) ? $"{_r.error_name} ({_r.error_code}) {_r.error_message}" : "no result"; }

/// A callback that counts its calls, fails when called synchronously, then runs _fn(result).
function cb(_name, _fn) {
	counters[$ _name] = 0;
	return method({t: id, n: _name, f: _fn}, function(_r) {
		if (!struct_exists(t.counters, n)) {// its step already ended (timed out): note it, don't run the check again
			t.log($"late callback {n}: {json_stringify(_r)}");
			return;
		}
		t.counters[$ n]++;
		if (t.in_call)
			t.fail(n, "callback ran inside the call (must be next frame or later)");
		f(_r);
	});
}
/// Run a PlayFab call with the synchronous-callback guard on.
function call(_fn) {
	in_call = true;
	var _ret = _fn();
	in_call = false;
	return _ret;
}

/// A step that expects an immediate failure: return value == _err and the callback once with the same error.
function expect_error(_name, _err, _fn) {
	var _c = cb(_name, method({t: id, n: _name, e: _err}, function(_r) {
		t.check(!_r.success && _r.error == e, n + " callback", "got " + t.why(_r));
		t.finish();
	}));
	var _ret = call(method({f: _fn, c: _c}, function() { return f(c); }));
	check(_ret == _err, _name + " return", $"returned {_ret}, expected {_err}");
}

/// A title-dependent check: success passes; a PlayFab error is a SKIP that says why.
function online(_name, _r, _ok = undefined) {
	if (_r.success) {
		if (is_undefined(_ok)) pass(_name);
		else check(_ok(_r), _name, "unexpected data: " + string(_r.data));
	}
	else if (_r.error == PLAYFAB_ERROR.API)
		skip(_name, "title answered " + why(_r));
	else
		fail(_name, why(_r));
}

steps = [];
function add(_name, _fn) { array_push(steps, {name: _name, run: method(self, _fn)}); }
function visit(_room) {
	array_push(steps, {name: "room " + room_get_name(_room), run: method({t: id, r: _room}, function() {
		t.shot_name = room_get_name(r);
		if (r != rm_playfab_menu && instance_exists(obj_demo_overlay)) obj_demo_overlay.result_title = "";	// show the guide
		room_goto(r);
		t.settle = 120;// the shot is taken at the end of the wait (Post-Draw)
		t.step_done = true;
	})});
}

// ---------- GMPlayFab: before login (no network) ----------
add("no secret key in this process", function() {
	var _j = json_stringify(__playfab_json_ints({Count: 10, Half: 0.5, List: [3, 4.25]}));
	check(string_pos("10.0", _j) == 0 && string_pos("4.25", _j) > 0 && string_pos("3.0", _j) == 0,
		"whole numbers sent as integers", _j);
	check(PLAYFAB_SERVER_SECRET_KEY() == "", "no secret key in this process", "unset PLAYFAB_SERVER_SECRET_KEY for the test");
	check(playfab_get_title_id() != "", "title id set", "extension option Title ID is empty");
	finish(1);
});
add("session-ticket call before login", function() {
	expect_error("session-ticket call before login", PLAYFAB_ERROR.NOT_LOGGED_IN,
		function(c) { return playfab_client_get_account_info({}, c); });
});
add("entity-token call before login", function() {
	expect_error("entity-token call before login", PLAYFAB_ERROR.NOT_LOGGED_IN,
		function(c) { return playfab_economy_get_inventory_items({Count: 5}, c); });
});
add("server call without secret", function() {
	expect_error("server call without secret", PLAYFAB_ERROR.NO_SECRET_KEY,
		function(c) { return playfab_server_get_title_data({}, c); });
});
add("missing required field", function() {
	expect_error("missing required field", PLAYFAB_ERROR.MISSING_ARGUMENT,
		function(c) { return playfab_client_login_with_email_address({Email: "a@b.c"}, c); });
});
add("request not a struct", function() {
	expect_error("request not a struct", PLAYFAB_ERROR.INVALID_ARGUMENT,
		function(c) { return playfab_client_get_title_data("x", c); });
});
add("older call shape before login", function() {
	var _ok = cb("older shape on_success", function(_r) { fail("older shape", "on_success ran before login"); });
	var _bad = cb("older shape on_failed", function(_r) {
		check(_r.error == PLAYFAB_ERROR.NOT_LOGGED_IN, "older shape on_failed", why(_r));
		finish();
	});
	call(method({o: _ok, b: _bad}, function() {
		return playfab_client_account_management_get_account_info({}, o, b); }));
	memo.expect_zero = "older shape on_success";
});
add("unknown title answers an error", function() {
	playfab_set_title_id("0A0A0");
	var _c = cb("unknown title", function(_r) {
		check(!_r.success && (_r.error == PLAYFAB_ERROR.API || _r.error == PLAYFAB_ERROR.NETWORK), "unknown title",
			"got " + why(_r));
		log("  unknown title -> " + why(_r) + $" http {_r.http_status}");
		playfab_set_title_id(test_title);
		finish();
	});
	call(method({c: _c}, function() {
		return playfab_client_login_with_custom_id({CustomId: "gmext_autotest_bad_title", CreateAccount: false}, c); }));
});
add("cancel_all", function() {
	var _c = cb("cancel_all", function(_r) {
		check(_r.error == PLAYFAB_ERROR.CANCELLED, "cancel_all", "got " + why(_r));
		finish(180);// the real answer arrives meanwhile and must be ignored
	});
	var _id = call(method({c: _c}, function() {
		return playfab_client_get_title_public_key({TitleSharedSecret: "gmext_autotest"}, c); }));
	check(_id >= 0, "cancel_all request sent", $"returned {_id}");
	playfab_cancel_all();
	check(playfab_pending_count() == 0, "cancel_all empties the queue");
});

// ---------- GMPlayFab: online on the test title ----------
add("login with custom id", function() {
	var _c = cb("login with custom id", function(_r) {
		if (!check(_r.success, "login with custom id", why(_r))) { finish(); return; }
		check(playfab_is_logged_in(), "login stored");
		check(playfab_get_playfab_id() != "", "PlayFabId stored");
		check(is_struct(playfab_get_entity()), "entity stored");
		finish();
	});
	call(method({c: _c, cid: custom_id}, function() {
		return playfab_client_login_with_custom_id({CustomId: cid, CreateAccount: true}, c); }));
});
add("older login shape", function() {
	var _o = new PlayFabClientAuthLoginWithCustomIdArgsOptional();
	_o.CustomId = custom_id;
	_o.CreateAccount = true;
	var _ok = cb("older login on_success", function(_r) {
		check(_r.success && is_string(_r.data.SessionTicket), "older login shape", why(_r));
		finish();
	});
	var _bad = cb("older login on_failed", function(_r) { fail("older login shape", why(_r)); finish(); });
	memo.expect_zero = "older login on_failed";
	call(method({o: _o, a: _ok, b: _bad}, function() { return playfab_client_auth_login_with_custom_id(o, a, b); }));
});
add("player data write", function() {
	memo.stamp = string(current_time) + "_" + string(irandom(99999));
	var _c = cb("player data write", function(_r) { online("player data write", _r); finish(); });
	call(method({c: _c, v: memo.stamp}, function() {
		return playfab_client_update_user_data({Data: {gmext_autotest: v}}, c); }));
});
add("player data read", function() {
	var _c = cb("player data read", function(_r) {
		online("player data read", _r, function(_r2) {
			return _r2.data.Data[$ "gmext_autotest"].Value == memo.stamp; });
		finish();
	});
	call(method({c: _c}, function() { return playfab_client_get_user_data({Keys: ["gmext_autotest"]}, c); }));
});
add("title data", function() {
	var _c = cb("title data", function(_r) { online("title data", _r); finish(); });
	call(method({c: _c}, function() { return playfab_client_get_title_data({}, c); }));
});
add("player statistics", function() {
	var _c = cb("player statistics", function(_r) { online("player statistics", _r); finish(); });
	call(method({c: _c}, function() { return playfab_client_get_player_statistics({}, c); }));
});
add("leaderboard", function() {
	var _c = cb("leaderboard", function(_r) {
		// a statistic nobody posted: PlayFab answers an empty board (or StatisticNotFound on some titles)
		if (!_r.success && _r.error == PLAYFAB_ERROR.API && _r.error_name == "StatisticNotFound")
			pass("leaderboard (StatisticNotFound is a valid answer)");
		else online("leaderboard", _r, function(_r2) { return is_array(_r2.data.Leaderboard); });
		finish();
	});
	call(method({c: _c}, function() {
		return playfab_client_get_leaderboard({StatisticName: "gmext_autotest", StartPosition: 0, MaxResultsCount: 5}, c); }));
});
add("CloudScript function SimpleEcho", function() {
	var _c = cb("CloudScript", function(_r) {
		online("CloudScript function SimpleEcho", _r, function(_r2) {
			log("  FunctionResult: " + string(_r2.data[$ "FunctionResult"]));
			return !is_undefined(_r2.data[$ "FunctionName"]); });
		finish();
	});
	call(method({c: _c}, function() {
		return playfab_cloudscript_execute_function({FunctionName: "SimpleEcho", FunctionParameter: "gmext"}, c); }));
});
add("economy inventory", function() {
	var _c = cb("economy inventory", function(_r) {
		online("economy inventory", _r, function(_r2) { return is_array(_r2.data[$ "Items"] ?? []); });
		finish();
	});
	call(method({c: _c}, function() { return playfab_economy_get_inventory_items({Count: 10}, c); }));
});
add("economy catalog search", function() {
	var _c = cb("economy catalog", function(_r) { online("economy catalog search", _r); finish(); });
	call(method({c: _c}, function() { return playfab_economy_search_items({Count: 5}, c); }));
});
add("matchmaking queue statistics", function() {
	var _c = cb("matchmaking", function(_r) { online("matchmaking queue statistics", _r); finish(); });
	call(method({c: _c}, function() {
		return playfab_multiplayer_get_queue_statistics({QueueName: "CentralizedTest"}, c); }));
});
add("lobby create", function() {
	var _me = playfab_get_entity();
	var _c = cb("lobby create", function(_r) {
		online("lobby create", _r, function(_r2) { memo.lobby = _r2.data.LobbyId; return is_string(memo.lobby); });
		finish();
	});
	call(method({c: _c, me: _me}, function() {
		return playfab_multiplayer_create_lobby({MaxPlayers: 2, Owner: me, Members: [{MemberEntity: me}],
			AccessPolicy: "Private", OwnerMigrationPolicy: "None", UseConnections: false,
			RestrictInvitesToLobbyOwner: true}, c); }));
});
add("lobby leave", function() {
	if (!is_string(memo[$ "lobby"])) { skip("lobby leave", "no lobby was made"); finish(1); return; }
	// players can't delete a lobby (game_server only): the last member leaving ends it
	var _c = cb("lobby leave", function(_r) { online("lobby leave", _r); finish(); });
	call(method({c: _c, l: memo.lobby, me: playfab_get_entity()}, function() {
		return playfab_multiplayer_leave_lobby({LobbyId: l, MemberEntity: me}, c); }));
});
add("entity token refresh", function() {
	var _before = playfab_get_login_data_entity_token().EntityToken;
	var _c = cb("entity token refresh", function(_r) {
		check(_r.success && playfab_is_logged_in() && is_struct(playfab_get_entity()), "entity token refresh", why(_r));
		finish();
	});
	call(method({c: _c}, function() { return playfab_authentication_get_entity_token({}, c); }));
});

// ---------- GMPlayFabParty (where Microsoft ships Party and this repo has its build) ----------
party_on = false;
function perr() { var _e = playfab_party_last_error(); return $"{_e} {playfab_party_get_error_message(_e)}"; }
function party_invite(_id) {
	var _i = new PartyInvitationConfiguration();
	_i.entity_ids = [];
	_i.identifier = _id;
	_i.revocability = PartyInvitationRevocability.ANYONE;
	return _i;
}
function party_net() {
	var _n = new PartyNetworkConfiguration();
	_n.max_user_count = 4;
	_n.max_device_count = 4;
	_n.max_users_per_device_count = 1;
	_n.max_devices_per_user_count = 1;
	_n.max_endpoints_per_device_count = 2;
	_n.direct_peer_connectivity_options = PartyDirectPeerConnectivityOptions.NONE;
	return _n;
}
/// A Party step: skipped when this platform has no GMPlayFabParty library.
function pstep(_name, _fn, _limit = 30) {
	add(_name, _fn);
	steps[array_length(steps) - 1].party = true;
	steps[array_length(steps) - 1].limit = _limit;
}

add("party before initialize", function() {
	if (!__GMPlayFabParty_is_available()) {
		skip("PlayFab Party", "no GMPlayFabParty library for this platform in the demo");
		finish(1);
		return;
	}
	party_on = true;
	check(!playfab_party_is_initialized(), "party not initialized at start");
	check(!playfab_party_create_local_user("x", "y") && playfab_party_last_error() == PartyExtensionError.NOT_INITIALIZED,
		"party call before initialize fails", perr());
	var _c = cb("party async before initialize", function(_r) {
		check(!_r.success && _r.error == PartyExtensionError.NOT_INITIALIZED, "party async call before initialize calls back",
			json_stringify(_r));
		finish();
	});
	playfab_party_set_callback_create_new_network(_c);
	call(function() { return playfab_party_create_new_network(party_invite("x"), party_net()); });
});
pstep("party initialize", function() {
	check(playfab_party_initialize(playfab_get_title_id()), "party initialize", perr());
	check(playfab_party_is_initialized(), "party is_initialized");
	check(playfab_party_processing_state_changes(), "party older pump call is harmless");
	finish(1);
});
pstep("party local user", function() {
	var _et = playfab_get_login_data_entity_token();
	check(playfab_party_create_local_user(_et.Entity.Id, _et.EntityToken), "party local user", perr());
	check(playfab_party_local_user_get_entity_id() == _et.Entity.Id, "party local user entity id");
	finish(1);
});
pstep("party chat control", function() {
	var _c = cb("party chat control", function(_r) {
		check(_r.success, "party chat control created", json_stringify(_r));
		finish();
	});
	playfab_party_set_callback_create_chat_control_completed(_c);
	call(function() { return playfab_party_create_local_chat_control("en-US"); });
});
pstep("party create network", function() {
	memo.invite = "gmext" + string(irandom(999999));
	var _c = cb("party create network", function(_r) {
		if (check(_r.success && is_string(_r[$ "serialized_network_descriptor"]), "party create network", json_stringify(_r)))
			memo.descriptor = _r.serialized_network_descriptor;
		finish();
	});
	playfab_party_set_callback_create_new_network(_c);
	call(function() { return playfab_party_create_new_network(party_invite(memo.invite), party_net()); });
}, 120);
pstep("party connect", function() {
	var _c = cb("party connect", function(_r) {
		check(_r.success, "party connect to network", json_stringify(_r));
		finish();
	});
	playfab_party_set_callback_connect_to_network_completed(_c);
	call(function() { return playfab_party_connect_to_network(memo[$ "descriptor"] ?? ""); });
}, 120);
pstep("party authenticate", function() {
	var _c = cb("party authenticate", function(_r) {
		check(_r.success, "party authenticate local user", json_stringify(_r));
		finish();
	});
	playfab_party_set_callback_authenticate_local_user_completed(_c);
	call(function() { return playfab_party_network_authenticate_local_user(memo.invite); });
}, 120);
pstep("party connect chat control", function() {
	var _c = cb("party connect chat control", function(_r) {
		check(_r.success, "party connect chat control", json_stringify(_r));
		finish();
	});
	playfab_party_set_callback_connect_chat_control_completed(_c);
	call(function() { return playfab_party_network_connect_chat_control(); });
});
pstep("party endpoint", function() {
	var _c = cb("party endpoint", function(_r) {
		check(_r.success, "party create endpoint", json_stringify(_r));
		finish(30);
	});
	playfab_party_set_callback_create_endpoint_completed(_c);
	call(function() { return playfab_party_network_create_endpoint(); });
});
pstep("party message", function() {
	memo.msg = undefined;
	playfab_party_set_callback_endpoint_message_received(function(_m) { memo.msg = _m; });
	var _b = buffer_create(16, buffer_fixed, 1);
	buffer_write(_b, buffer_text, "gmext!");
	check(playfab_party_endpoint_send_message(_b, 6, PartySendMessageOptions.GUARANTEED_DELIVERY), "party send message",
		perr());
	check(!playfab_party_endpoint_send_message(_b, 64, PartySendMessageOptions.GUARANTEED_DELIVERY)
		&& playfab_party_last_error() == PartyExtensionError.INVALID_ARGUMENT, "party send refuses a length past the buffer");
	buffer_delete(_b);
	finish(180);
});
pstep("party message arrives", function() {
	if (is_undefined(memo.msg)) {
		skip("party message arrives", "no copy came back to the sending device (one device only: needs a second one)");
		finish(1);
		return;
	}
	var _info = playfab_party_info_message();
	var _small = buffer_create(2, buffer_fixed, 1);
	check(playfab_party_read_message(_small, 0) == 0 && playfab_party_last_error() == PartyExtensionError.INVALID_ARGUMENT,
		"party read refuses a too-small buffer");
	buffer_delete(_small);
	var _b = buffer_create(_info.size, buffer_fixed, 1);
	playfab_party_read_message(_b, 0);
	var _text = buffer_read(_b, buffer_text);
	buffer_delete(_b);
	playfab_party_read_message_done();
	check(_text == "gmext!", "party message arrives", _text);
	finish(1);
});
pstep("party leave", function() {
	var _c = cb("party leave", function(_r) {
		check(_r.success, "party leave network", json_stringify(_r));
		finish();
	});
	playfab_party_set_callback_leave_network_completed(_c);
	call(function() { return playfab_party_network_leave_network(); });
});
pstep("party cleanup", function() {
	playfab_party_cleanup();
	check(!playfab_party_is_initialized(), "party cleanup");
	check(!playfab_party_create_local_user("x", "y") && playfab_party_last_error() == PartyExtensionError.NOT_INITIALIZED,
		"party call after cleanup fails", perr());
	finish(1);
});

add("demo answer panel", function() {
	var _c = cb("demo answer panel", function(_r) {
		demo_show(_r);
		var _o = instance_exists(obj_demo_overlay) ? obj_demo_overlay : noone;
		check(_o != noone && string_pos(_r.success ? "OK:" : "Failed:", _o.result_title) == 1 && array_length(_o.result_lines) > 0,
			"demo shows an answer as text", _o == noone ? "no overlay" : _o.result_title);
		demo_show("plain text");
		check(_o != noone && _o.result_title == "Message" && _o.result_lines[0] == "plain text", "demo shows text");
		demo_show(_r);	// the menu's screenshot shows it
		finish();
	});
	call(method({c: _c}, function() { return playfab_client_get_time({}, c); }));
});

// ---------- demo rooms (logged in) ----------
visit(rm_playfab_menu);
visit(rm_playfab_login);
visit(rm_playfab_player_data_management);
visit(rm_playfab_title_wide);
visit(rm_playfab_cloud_script);
visit(rm_playfab_matchmaking);
visit(rm_playfab_matchmaking_lobbies);
visit(rm_playfab_friends);
visit(rm_playfab_account);

add("logout", function() {
	room_goto(rm_playfab_menu);
	playfab_logout();
	check(!playfab_is_logged_in(), "logout clears the login");
	expect_error("call after logout", PLAYFAB_ERROR.NOT_LOGGED_IN,
		function(c) { return playfab_client_get_account_info({}, c); });
});

log($"GMPlayFab {PLAYFAB_VERSION} autotest on {custom_id}, title {playfab_get_title_id()}, {array_length(steps)} steps");
