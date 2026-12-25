
event_inherited();

text = "Get Player Statistic Versions"

dialog_text = "StatisticName"
dialog_text_default = "Statistic_Max"

dialog_func = function(str)
	{
		var _required = new PlayFabClientPlayerDataManagementGetPlayerStatisticVersionsArgsRequired()
			_required.StatisticName = str
			playfab_client_player_data_management_get_player_statistic_versions(_required, {},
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

