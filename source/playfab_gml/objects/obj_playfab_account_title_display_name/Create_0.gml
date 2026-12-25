
event_inherited();

text = "Title Display Name"


dialog_text = "DisplayName"
dialog_text_default = ""

dialog_func = function(str)
	{
		var _required = new PlayFabClientAccountManagementUpdateUserTitleDisplayNameArgsRequired()
			_required.DisplayName = str
			playfab_client_account_management_title_display_name(_required,
					function(data)
					{
						demo_show(data)
						show_debug_message(data)
					},
					function(err)
					{
						demo_show(err)
						show_debug_message(err)
					})
	}

