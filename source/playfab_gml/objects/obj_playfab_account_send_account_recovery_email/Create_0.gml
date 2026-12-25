
event_inherited();

text = "Send Account Recovery Email"

dialog_text = "Email"
dialog_text_default = ""

dialog_func = function(str)
	{
		var _required = new PlayFabClientAccountManagementSendAccountRecoveryEmailArgsRequired()
			_required.Email = str
			playfab_client_account_management_send_account_recovery_email(_required,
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