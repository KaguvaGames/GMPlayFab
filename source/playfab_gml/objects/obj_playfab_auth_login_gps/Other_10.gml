
var _optional = new PlayFabClientAuthLoginWithGooglePlayGamesServicesArgsOptional()
_optional.ServerAuthCode = token
_optional.CreateAccount = true
playfab_client_auth_login_with_google_play_games_services(_optional,
		function(data){with(obj_playfab_auth_controller) login_success(data)},
		function(error){with(obj_playfab_auth_controller) login_failed(error)}
	)
