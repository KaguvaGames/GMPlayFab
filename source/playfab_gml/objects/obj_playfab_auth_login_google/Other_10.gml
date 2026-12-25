
show_debug_message("ServerAuthCode: ")
show_debug_message(token)
var _optional = new PlayFabClientAuthLoginWithGoogleAccountArgsOptional()
_optional.ServerAuthCode = token
_optional.CreateAccount = true
playfab_client_auth_login_with_google_account(_optional,
		function(data){with(obj_playfab_auth_controller) login_success(data)},
		function(error){with(obj_playfab_auth_controller) login_failed(error)}
	)
