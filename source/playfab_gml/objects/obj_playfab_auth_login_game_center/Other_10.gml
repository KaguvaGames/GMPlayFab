

if(GameCenter_LocalPlayer_IsAuthenticated())
{
	var _struct = json_parse(GameCenter_LocalPlayer_GetInfo())

	show_debug_message(_struct)
	show_debug_message(_struct.playerID)

	var _optional = new PlayFabClientAuthLoginWithGameCenterArgsOptional()
	_optional.PlayerId = _struct.playerID
	_optional.CreateAccount = true
	playfab_client_auth_login_with_game_center(_optional,
			function(data){with(obj_playfab_auth_controller) login_success(data)},
			function(error){with(obj_playfab_auth_controller) login_failed(error)}
		)
}


