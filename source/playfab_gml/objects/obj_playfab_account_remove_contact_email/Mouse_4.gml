
var _optional = new PlayFabClientAccountManagementRemoveContactEmailArgsOptional()
playfab_client_account_management_remove_contact_email(_optional,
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
