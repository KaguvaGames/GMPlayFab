
var _optional = new PlayFabClientAuthLoginWithFacebookArgsOptional()
_optional.AccessToken = token
_optional.CreateAccount = true
playfab_client_auth_login_with_facebook(_optional,
		function(data){with(obj_playfab_auth_controller) login_success(data)},
		function(error){with(obj_playfab_auth_controller) login_failed(error)}
	)
