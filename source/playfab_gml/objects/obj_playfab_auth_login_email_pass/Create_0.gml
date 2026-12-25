
event_inherited();

text = "Email/Pass"


dialog_text = "email,password"
dialog_text_default = "test@email.com,ABC123"

dialog_func = function(str)
	{
		var array = string_split(str,",")
		var email = array[0]
		var pass = array[1]
		var _required = new PlayFabClientAuthLoginWithEmailAddressArgsRequired()
		_required.Email = email
		_required.Password = pass
		playfab_client_auth_login_with_email_address(_required, {},
				function(data){with(obj_playfab_auth_controller) login_success(data)},
				function(error){with(obj_playfab_auth_controller) login_failed(error)}
			)
	}


