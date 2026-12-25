
event_inherited();

text = "Get Player Statistics"

dialog_text = "StatisticNames"
dialog_text_default = "key1,key2"

dialog_func = function(str)
	{
		var _array = string_split(str,",")
		var _required = new PlayFabClientPlayerDataGetPlayerStatisticsArgsRequired()
			_required.StatisticName = _array[0]
			playfab_client_player_data_get_player_statistics(_required, {},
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

