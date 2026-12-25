
event_inherited();

text = "CustomId"


dialog_text = "Custom Uid"
dialog_text_default = "MyTestingUID"

dialog_func = function(str)
	{
		var _optional = new PlayFabClientAuthLoginWithCustomIdArgsOptional()
			_optional.CustomId = str
			_optional.CreateAccount = true
			playfab_client_auth_login_with_custom_id(_optional,
				function(data){with(obj_playfab_auth_controller) login_success(data)},
				function(error){with(obj_playfab_auth_controller) login_failed(error)}
			)
	}
