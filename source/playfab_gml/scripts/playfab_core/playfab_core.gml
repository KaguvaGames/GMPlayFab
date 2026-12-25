// GMPlayFab core (hand-written). Every generated playfab_<api>_<call> function (scripts/playfab_api) calls
// __playfab_call, which checks the request, adds the auth header, sends it, and ALWAYS calls the callback once:
//   - with the answer when PlayFab replies (next frames),
//   - with a failure when it can't be sent (not logged in, missing field, no secret key...): next frame, never
//     inside the call itself, so code after the call runs first in every case (obj_playfab_core's Begin Step),
//   - with PLAYFAB_ERROR.TIMEOUT when no answer comes in time (extension option "Request Timeout", seconds),
//   - with PLAYFAB_ERROR.CANCELLED from playfab_cancel_all().
//
// The callback gets one struct (the "result"):
//   success        true when PlayFab answered 2xx with code 2xx
//   error          PLAYFAB_ERROR (NONE on success)
//   error_code     PlayFab's numeric error (PLAYFAB_ERROR_CODE), 0 when PlayFab didn't send one
//   error_name     PlayFab's error name ("AccountNotFound"...) or ours ("NotLoggedIn"...)
//   error_message  readable text
//   error_details  PlayFab's errorDetails struct, or undefined
//   data           PlayFab's "data" (the call's result), or undefined
//   code, status   PlayFab's HTTP code and status text ("OK"...)
//   http_status    the HTTP status (0 when nothing was received)
//   result         the raw answer text (older code parsed it)
//   request_id     the id the call returned
//   name, url      the GML function and the PlayFab URL
//
// Older call shapes still work: (required, optional, on_success, on_failed), (optional, on_success, on_failed),
// (on_success, on_failed). on_success gets the same result struct (result.data is what it read before).
//
// Login: a successful Client login (any LoginWith*, RegisterPlayFabUser), AuthenticateGameServerWithCustomId or
// Authentication/GetEntityToken (for yourself) is stored by the library; later calls use its session ticket and
// entity token. Server/Admin calls need the developer secret key, read ONLY from the environment variable
// PLAYFAB_SERVER_SECRET_KEY (dedicated servers). Never put it in a client build, datafiles or the repository.

#macro PLAYFAB_VERSION "2.0.0"
#macro PLAYFAB_SESSION_FILE "playfab_session.dat"
#macro PLAYFAB_FOLDER "PlayFab"
#macro PLAYFAB_TITLE_ID playfab_get_title_id()
#macro PLAYFAB_ENDPOINT playfab_get_endpoint()

/// Which header a call needs (from PlayFab's spec).
enum PLAYFAB_AUTH {
	NONE,			// no header (logins)
	SESSION_TICKET,	// X-Authorization: the player's session ticket (Client API)
	ENTITY_TOKEN,	// X-EntityToken: the logged-in entity's token (Multiplayer, Economy, CloudScript...)
	SECRET_KEY,		// X-SecretKey: the developer secret (Server, Admin: servers only)
	ANY,			// secret key if there is one, else entity token, else session ticket (GetEntityToken)
}

/// What went wrong (result.error, and the negative value a call returns).
enum PLAYFAB_ERROR {
	NONE = 0,
	NOT_LOGGED_IN = -1,		// the call needs a login (session ticket / entity token) and there is none
	NO_SECRET_KEY = -2,		// a Server/Admin call without PLAYFAB_SERVER_SECRET_KEY in the environment
	NO_TITLE_ID = -3,		// extension option "Title ID" is empty (and no playfab_set_title_id)
	MISSING_ARGUMENT = -4,	// a required request field is missing or undefined (error_message names it)
	INVALID_ARGUMENT = -5,	// the request isn't a struct, or can't be turned into JSON
	REQUEST_FAILED = -6,	// http_request refused to start the request
	NETWORK = -7,			// no answer: offline, DNS, TLS, connection refused
	TIMEOUT = -8,			// no answer within "Request Timeout" seconds
	INVALID_RESPONSE = -9,	// the answer isn't PlayFab JSON
	API = -10,				// PlayFab answered with an error: see error_code / error_name / error_message
	CANCELLED = -11,		// playfab_cancel_all()
}

/// @func playfab_error_name(error)
/// @desc The name of a PLAYFAB_ERROR value, for logs.
/// @param {Real} error
/// @returns {String}
function playfab_error_name(_error) {
	switch (_error) {
		case PLAYFAB_ERROR.NONE: return "None";
		case PLAYFAB_ERROR.NOT_LOGGED_IN: return "NotLoggedIn";
		case PLAYFAB_ERROR.NO_SECRET_KEY: return "NoSecretKey";
		case PLAYFAB_ERROR.NO_TITLE_ID: return "NoTitleId";
		case PLAYFAB_ERROR.MISSING_ARGUMENT: return "MissingArgument";
		case PLAYFAB_ERROR.INVALID_ARGUMENT: return "InvalidArgument";
		case PLAYFAB_ERROR.REQUEST_FAILED: return "RequestFailed";
		case PLAYFAB_ERROR.NETWORK: return "Network";
		case PLAYFAB_ERROR.TIMEOUT: return "Timeout";
		case PLAYFAB_ERROR.INVALID_RESPONSE: return "InvalidResponse";
		case PLAYFAB_ERROR.API: return "Api";
		case PLAYFAB_ERROR.CANCELLED: return "Cancelled";
	}
	return "Unknown";
}

#region Settings

/// @func playfab_init()
/// @desc Optional: makes the core object now. Every call does it anyway.
function playfab_init() {
	__playfab_core();
}

/// @func playfab_get_title_id()
/// @returns {String} the title ID: playfab_set_title_id's, else extension option "Title ID"
function playfab_get_title_id() {
	if (variable_global_exists("__playfab_title_id_set") && global.__playfab_title_id_set != "")
		return global.__playfab_title_id_set;
	var _id = extension_get_option_value("PlayFab", "Title ID");
	return is_string(_id) ? _id : "";
}

/// @func playfab_set_title_id(title_id)
/// @desc Use another title than the extension option (tests, tools). "" goes back to the option.
/// @param {String} title_id
function playfab_set_title_id(_title_id) {
	global.__playfab_title_id_set = string(_title_id);
}

/// @func playfab_get_endpoint()
/// @returns {String} extension option "Endpoint", else https://<title id>.playfabapi.com ("" without a title ID)
function playfab_get_endpoint() {
	var _title = playfab_get_title_id();
	if (variable_global_exists("__playfab_title_id_set") && global.__playfab_title_id_set != "")
		return "https://" + _title + ".playfabapi.com";
	var _ep = extension_get_option_value("PlayFab", "Endpoint");
	if (is_string(_ep) && _ep != "")
		return string_trim_end(_ep, ["/"]);
	return (_title == "") ? "" : ("https://" + _title + ".playfabapi.com");
}

/// @func PLAYFAB_SERVER_SECRET_KEY()
/// @desc The developer secret key for Server/Admin calls: environment variable PLAYFAB_SERVER_SECRET_KEY only.
/// @returns {String} "" when not set (always on clients)
function PLAYFAB_SERVER_SECRET_KEY() {
	return environment_get_variable("PLAYFAB_SERVER_SECRET_KEY");
}

/// @func playfab_get_timeout()
/// @returns {Real} seconds a request may wait for an answer (option "Request Timeout", default 30)
function playfab_get_timeout() {
	var _t = extension_get_option_value("PlayFab", "Request Timeout");
	_t = is_string(_t) ? real(string_digits(_t) == "" ? "30" : _t) : (is_real(_t) ? _t : 30);
	return (_t > 0) ? _t : 30;
}

#endregion

#region Login state

/// @func playfab_is_logged_in()
/// @returns {Bool} true after a stored login (see the top of this file)
function playfab_is_logged_in() {
	return __playfab_core().login;
}

/// @func playfab_get_login_data()
/// @returns {Struct} a copy of the stored login result ({} when logged out)
function playfab_get_login_data() {
	return variable_clone(__playfab_core().login_data);
}

/// @func playfab_get_login_data_entity_token()
/// @returns {Struct|Undefined} a copy of the stored {EntityToken, Entity:{Id, Type}, TokenExpiration}, or undefined
function playfab_get_login_data_entity_token() {
	var _ld = __playfab_core().login_data;
	if (!is_struct(_ld) || !is_struct(_ld[$ "EntityToken"]))
		return undefined;
	return variable_clone(_ld.EntityToken);
}

/// @func playfab_get_entity()
/// @returns {Struct|Undefined} the logged-in entity key {Id, Type}, or undefined
function playfab_get_entity() {
	var _et = playfab_get_login_data_entity_token();
	return is_struct(_et) ? _et[$ "Entity"] : undefined;
}

/// @func playfab_get_playfab_id()
/// @returns {String} the logged-in player's PlayFabId, or "" (servers and logged out)
function playfab_get_playfab_id() {
	var _ld = __playfab_core().login_data;
	return (is_struct(_ld) && is_string(_ld[$ "PlayFabId"])) ? _ld.PlayFabId : "";
}

/// @func playfab_logout()
/// @desc Forgets the stored login (and the old session file). Requests already sent still answer.
function playfab_logout() {
	if (file_exists(PLAYFAB_SESSION_FILE))
		file_delete(PLAYFAB_SESSION_FILE);
	var _core = __playfab_core();
	_core.login_data = {};
	_core.login = false;
	if (object_exists(asset_get_index("obj_playfab_pubsub")))
		with (asset_get_index("obj_playfab_pubsub")) instance_destroy();
}

/// @func playfab_client_auth_logout()
/// @desc Older name of playfab_logout.
function playfab_client_auth_logout() {
	playfab_logout();
}

#endregion

#region Requests

/// @func playfab_pending_count()
/// @returns {Real} requests sent and not answered yet
function playfab_pending_count() {
	return array_length(struct_get_names(__playfab_core().requests));
}

/// @func playfab_cancel_all()
/// @desc Ends every pending request: each callback runs now with PLAYFAB_ERROR.CANCELLED; late answers are ignored.
function playfab_cancel_all() {
	var _core = __playfab_core();
	var _ids = struct_get_names(_core.requests);
	for (var i = 0; i < array_length(_ids); i++) {
		var _p = _core.requests[$ _ids[i]];
		struct_remove(_core.requests, _ids[i]);
		__playfab_deliver(_p, __playfab_fail(_p, PLAYFAB_ERROR.CANCELLED, "Cancelled by playfab_cancel_all"));
	}
}

/// The persistent core instance (HTTP answers arrive there); made on first use.
function __playfab_core() {
	if (!instance_exists(obj_playfab_core))
		instance_create_depth(0, 0, 0, obj_playfab_core);
	return obj_playfab_core.id;
}

/// Copy the fields of _from into _into, skipping undefined (constructors start every field undefined).
function __playfab_struct_insert_from_struct(_into, _from) {
	if (!is_struct(_from) || is_callable(_from))
		return _into;
	var _names = struct_get_names(_from);
	for (var i = 0; i < array_length(_names); i++) {
		var _v = _from[$ _names[i]];
		if (!is_undefined(_v))
			_into[$ _names[i]] = _v;
	}
	return _into;
}

function __playfab_new_result(_p) {
	return {
		success: false, error: PLAYFAB_ERROR.NONE, error_code: 0, error_name: "", error_message: "",
		error_details: undefined, data: undefined, code: 0, status: "", http_status: 0, result: "",
		request_id: _p.request_id, name: _p.name, url: _p.url,
	};
}

function __playfab_fail(_p, _error, _message) {
	var _r = __playfab_new_result(_p);
	_r.error = _error;
	_r.error_name = playfab_error_name(_error);
	_r.error_message = _message;
	return _r;
}

/// A copy of _v where whole numbers are int64: json_stringify writes a real 10 as "10.0", which PlayFab's newer
/// services (Economy v2...) reject as "Invalid JSON" for integer fields.
function __playfab_json_ints(_v) {
	if (is_real(_v))
		return (frac(_v) == 0 && abs(_v) < 9007199254740992) ? int64(_v) : _v;
	if (is_array(_v)) {
		var _n = array_length(_v), _a = array_create(_n);
		for (var i = 0; i < _n; i++)
			_a[i] = __playfab_json_ints(_v[i]);
		return _a;
	}
	if (is_struct(_v) && !is_callable(_v)) {
		var _names = struct_get_names(_v), _s = {};
		for (var i = 0; i < array_length(_names); i++) {
			var _x = _v[$ _names[i]];
			if (!is_undefined(_x))
				_s[$ _names[i]] = __playfab_json_ints(_x);
		}
		return _s;
	}
	return _v;
}

/// Call the right callback once.
function __playfab_deliver(_p, _r) {
	if (_r.success)
		__playfab_store_login(_p, _r.data);
	if (is_callable(_p.callback))
		_p.callback(_r);
	else if (_r.success) {
		if (is_callable(_p.on_success)) _p.on_success(_r);
	}
	else if (is_callable(_p.on_failed))
		_p.on_failed(_r);
}

/// Failure found before sending: deliver it next frame, return the error.
function __playfab_fail_later(_p, _error, _message) {
	var _r = __playfab_fail(_p, _error, _message);
	if (PLAYFAB_DEBUG_LOG)
		show_debug_message($"[PlayFab] {_p.name}: {_r.error_name} {_message}");
	var _core = __playfab_core();
	array_push(_core.later, {p: _p, r: _r, frame: _core.frame});// obj_playfab_core's Begin Step, next frame
	return _error;
}

/// Logins the library keeps (see the top of this file).
function __playfab_store_login(_p, _data) {
	if (!is_struct(_data))
		return;
	var _core = __playfab_core();
	if (string_starts_with(_p.url, "/Client/") && is_string(_data[$ "SessionTicket"])) {
		_core.login_data = variable_clone(_data);
		_core.login = true;
	}
	else if (_p.url == "/GameServerIdentity/AuthenticateGameServerWithCustomId" && is_struct(_data[$ "EntityToken"])) {
		_core.login_data = variable_clone(_data);
		_core.login = true;
	}
	else if (_p.url == "/Authentication/GetEntityToken" && !_p.for_other && is_string(_data[$ "EntityToken"])) {
		if (!is_struct(_core.login_data))
			_core.login_data = {};
		_core.login_data.EntityToken = variable_clone(_data);
		_core.login = true;
	}
}

#macro PLAYFAB_DEBUG_LOG (extension_get_option_value("PlayFab", "Debug Log") == true)

/// Every generated function lands here. Returns the request id (>= 0) or a negative PLAYFAB_ERROR.
function __playfab_call(_url, _auth, _required, _title_id, _name, _a0, _a1, _a2, _a3) {
	var _p = {
		request_id: -1, name: _name, url: _url, callback: undefined, on_success: undefined, on_failed: undefined,
		start: current_time, for_other: false,
	};
	// Call shapes, told apart by argument types (argument_count counts the declared parameters, not the passed ones):
	//   (request, callback)                              callback(result) on success and failure
	//   (required, optional, on_success, on_failed)      older: optional is a struct (or undefined with callbacks after)
	//   (optional, on_success, on_failed)                older: both callbacks given
	//   (on_success, on_failed)                          older, no request
	// (is_struct is true for methods too: always test is_callable first.)
	// (optional, on_success) alone can't be told from (request, callback): on_success then gets failures too.
	var _req = {}, _src = _a0;
	if (is_callable(_a0)) {
		_src = undefined; _p.on_success = _a0; _p.on_failed = _a1;
	}
	else if (is_callable(_a1) && is_callable(_a2)) {
		_p.on_success = _a1; _p.on_failed = _a2;
	}
	else if ((is_struct(_a1) && !is_callable(_a1)) || (is_undefined(_a1) && (!is_undefined(_a2) || !is_undefined(_a3)))) {
		_p.on_success = _a2; _p.on_failed = _a3;
		__playfab_struct_insert_from_struct(_req, _a1);
	}
	else if (is_callable(_a1) || is_undefined(_a1))
		_p.callback = _a1;
	else
		return __playfab_fail_later(_p, PLAYFAB_ERROR.INVALID_ARGUMENT, "the second argument must be a callback or a struct");

	if (!is_undefined(_src) && (!is_struct(_src) || is_callable(_src)))
		return __playfab_fail_later(_p, PLAYFAB_ERROR.INVALID_ARGUMENT, "the request must be a struct");
	// required/request fields first, the optional struct's on top of them was the old order: keep request wins
	var _merged = __playfab_struct_insert_from_struct({}, _req);
	__playfab_struct_insert_from_struct(_merged, _src);
	_req = _merged;

	for (var i = 0; i < array_length(_required); i++)
		if (is_undefined(_req[$ _required[i]]))
			return __playfab_fail_later(_p, PLAYFAB_ERROR.MISSING_ARGUMENT, "missing request field " + _required[i]);

	var _endpoint = playfab_get_endpoint();
	if (_endpoint == "")
		return __playfab_fail_later(_p, PLAYFAB_ERROR.NO_TITLE_ID, "set the PlayFab extension option Title ID");
	if (_title_id && is_undefined(_req[$ "TitleId"]))
		_req.TitleId = playfab_get_title_id();
	_p.for_other = !is_undefined(_req[$ "Entity"]);

	var _headers = ds_map_create();
	_headers[? "Content-Type"] = "application/json";
	_headers[? "X-PlayFabSDK"] = "GMPlayFab-" + PLAYFAB_VERSION;
	var _ld = __playfab_core().login_data;
	var _ticket = (is_struct(_ld) && is_string(_ld[$ "SessionTicket"])) ? _ld.SessionTicket : "";
	var _token = (is_struct(_ld) && is_struct(_ld[$ "EntityToken"]) && is_string(_ld.EntityToken[$ "EntityToken"]))
		? _ld.EntityToken.EntityToken : "";
	var _err = PLAYFAB_ERROR.NONE;
	switch (_auth) {
		case PLAYFAB_AUTH.SESSION_TICKET:
			if (_ticket == "") _err = PLAYFAB_ERROR.NOT_LOGGED_IN; else _headers[? "X-Authorization"] = _ticket;
			break;
		case PLAYFAB_AUTH.ENTITY_TOKEN:
			if (_token == "") _err = PLAYFAB_ERROR.NOT_LOGGED_IN; else _headers[? "X-EntityToken"] = _token;
			break;
		case PLAYFAB_AUTH.SECRET_KEY:
			var _key = PLAYFAB_SERVER_SECRET_KEY();
			if (_key == "") _err = PLAYFAB_ERROR.NO_SECRET_KEY; else _headers[? "X-SecretKey"] = _key;
			break;
		case PLAYFAB_AUTH.ANY:
			var _key2 = PLAYFAB_SERVER_SECRET_KEY();
			if (_key2 != "") _headers[? "X-SecretKey"] = _key2;
			else if (_token != "") _headers[? "X-EntityToken"] = _token;
			else if (_ticket != "") _headers[? "X-Authorization"] = _ticket;
			else _err = PLAYFAB_ERROR.NOT_LOGGED_IN;
			break;
	}
	if (_err != PLAYFAB_ERROR.NONE) {
		ds_map_destroy(_headers);
		return __playfab_fail_later(_p, _err, (_err == PLAYFAB_ERROR.NO_SECRET_KEY)
			? "Server/Admin call: set the environment variable PLAYFAB_SERVER_SECRET_KEY (servers only)"
			: "log in first");
	}

	var _body;
	try { _body = json_stringify(__playfab_json_ints(_req)); }
	catch (_ex) {
		ds_map_destroy(_headers);
		return __playfab_fail_later(_p, PLAYFAB_ERROR.INVALID_ARGUMENT, "the request can't be turned into JSON");
	}

	var _core = __playfab_core();
	var _id = http_request(_endpoint + _url, "POST", _headers, _body);
	ds_map_destroy(_headers);
	if (_id < 0)
		return __playfab_fail_later(_p, PLAYFAB_ERROR.REQUEST_FAILED, "http_request failed");
	_p.request_id = _id;
	_core.requests[$ string(_id)] = _p;
	if (PLAYFAB_DEBUG_LOG)
		show_debug_message($"[PlayFab] {_name} -> {_url} (#{_id})");
	return _id;
}

/// obj_playfab_core's Async HTTP event.
function __playfab_on_http(_async) {
	if (_async[? "status"] == 1)
		return;// still downloading
	var _core = __playfab_core();
	var _key = string(_async[? "id"]);
	var _p = _core.requests[$ _key];
	if (is_undefined(_p))
		return;// not ours, or cancelled / timed out
	struct_remove(_core.requests, _key);

	var _r = __playfab_new_result(_p);
	_r.http_status = _async[? "http_status"] ?? 0;
	var _text = _async[? "result"];
	_r.result = is_string(_text) ? _text : "";

	var _json = undefined;
	if (_r.result != "")
		try { _json = json_parse(_r.result); } catch (_ex) { _json = undefined; }

	if (_async[? "status"] < 0 && !is_struct(_json)) {
		_r.error = PLAYFAB_ERROR.NETWORK;
		_r.error_name = playfab_error_name(_r.error);
		_r.error_message = $"no answer from PlayFab (HTTP {_r.http_status})";
	}
	else if (!is_struct(_json)) {
		_r.error = PLAYFAB_ERROR.INVALID_RESPONSE;
		_r.error_name = playfab_error_name(_r.error);
		_r.error_message = $"the answer isn't JSON (HTTP {_r.http_status})";
	}
	else {
		_r.code = _json[$ "code"] ?? _r.http_status;
		_r.status = _json[$ "status"] ?? "";
		_r.data = _json[$ "data"];
		if (_r.http_status >= 200 && _r.http_status < 300 && _r.code >= 200 && _r.code < 300)
			_r.success = true;
		else {
			_r.error = PLAYFAB_ERROR.API;
			_r.error_code = _json[$ "errorCode"] ?? 0;
			_r.error_name = _json[$ "error"] ?? playfab_error_name(_r.error);
			_r.error_message = _json[$ "errorMessage"] ?? $"HTTP {_r.http_status}";
			_r.error_details = _json[$ "errorDetails"];
		}
	}
	if (PLAYFAB_DEBUG_LOG)
		show_debug_message($"[PlayFab] {_p.name} <- {_r.success ? "OK" : (_r.error_name + ": " + _r.error_message)}");
	__playfab_deliver(_p, _r);
}

/// obj_playfab_core's Begin Step: deliver the failures found before sending (queued in an earlier frame).
function __playfab_deliver_later() {
	var _core = __playfab_core();
	_core.frame++;
	if (array_length(_core.later) == 0)
		return;
	var _now = [], _keep = [];
	for (var i = 0; i < array_length(_core.later); i++)
		array_push((_core.later[i].frame < _core.frame) ? _now : _keep, _core.later[i]);
	_core.later = _keep;
	for (var i = 0; i < array_length(_now); i++)
		__playfab_deliver(_now[i].p, _now[i].r);
}

/// obj_playfab_core's Step: time out requests with no answer.
function __playfab_check_timeouts() {
	var _core = __playfab_core();
	var _ids = struct_get_names(_core.requests);
	if (array_length(_ids) == 0)
		return;
	var _limit = playfab_get_timeout() * 1000;
	for (var i = 0; i < array_length(_ids); i++) {
		var _p = _core.requests[$ _ids[i]];
		if (current_time - _p.start > _limit) {
			struct_remove(_core.requests, _ids[i]);
			__playfab_deliver(_p, __playfab_fail(_p, PLAYFAB_ERROR.TIMEOUT, $"no answer in {_limit / 1000} s"));
		}
	}
}

#endregion
