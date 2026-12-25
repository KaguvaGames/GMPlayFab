
event_inherited();

text = "Regis Email/Pass"


dialog_text = "email,password"
dialog_text_default = "test@email.com,ABC123"

dialog_func = function(str)
	{
		var array = string_split(str,",")
		var email = array[0]
		var pass = array[1]
		var _required = new PlayFabClientAuthRegisterPlayfabUserArgsRequired()
		_required.Email = email
		_required.Password = pass
		_required.Username = email
		playfab_client_auth_register_playfab_user(_required, {},
				function(data)
				{
					demo_show(data)
					show_debug_message(data)
				},
				function(error)
				{
					demo_show(error)
					show_debug_message(error)
				}
			)
	}


