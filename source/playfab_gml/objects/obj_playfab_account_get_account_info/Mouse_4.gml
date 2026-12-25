
var _optional = new PlayFabClientAccountManagementGetAccountInfoArgsOptional()
playfab_client_account_management_get_account_info(_optional,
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

