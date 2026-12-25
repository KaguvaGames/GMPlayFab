
var _optional = new PlayFabClientAccountManagementGetPlayerProfileArgsOptional()
playfab_client_account_management_get_player_profile(_optional,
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

