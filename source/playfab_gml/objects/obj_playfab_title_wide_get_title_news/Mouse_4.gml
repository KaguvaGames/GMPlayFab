
var _optional = new PlayFabClientTitleDataGetTitleNewsArgsOptional()
playfab_client_title_data_get_title_news(_optional,
			function(data)
			{
				demo_show(data)
				show_debug_message(data)
			},
			function(err)
			{
				demo_show(err)
				show_debug_message(err)
			}
		)