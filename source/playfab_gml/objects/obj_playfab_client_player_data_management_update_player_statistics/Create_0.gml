
event_inherited();

text = "Update Player Statistics"

dialog_text = "StatisticName,Value,Version"
dialog_text_default = "Statistic_Max,100,0"

dialog_func = function(str)
	{
		var array = string_split(str,",")
		var StatisticUpdate = {StatisticName: array[0],Value: array[1],Version: array[2]}
		var _required = new PlayFabClientPlayerDataManagementUpdatePlayerStatisticsArgsRequired()
			_required.Statistics = [StatisticUpdate]
			playfab_client_player_data_management_update_player_statistics(_required, {},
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

