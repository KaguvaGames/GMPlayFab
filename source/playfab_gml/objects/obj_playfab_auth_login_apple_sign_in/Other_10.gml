
var _required = new PlayFabClientAuthLoginWithAppleArgsRequired()
_required.IdentityToken = token
var _optional = new PlayFabClientAuthLoginWithAppleArgsOptional()
_optional.CreateAccount = true
playfab_client_auth_login_with_apple(_required, _optional,
		function(data){with(obj_playfab_auth_controller) login_success(data)},
		function(error){with(obj_playfab_auth_controller) login_failed(error)}
	)
