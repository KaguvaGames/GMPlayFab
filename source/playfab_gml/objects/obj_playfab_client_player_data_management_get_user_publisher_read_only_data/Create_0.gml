
event_inherited();

text = "Get User Publisher Read Only Data"

dialog_text = "StatisticNames"
dialog_text_default = "key1,key2"

dialog_func = function(str)
	{
		var _array = string_split(str,",")
		var _optional = new PlayFabClientPlayerDataGetUserPublisherReadOnlyDataArgsOptional()
		_optional.Keys = _array
		playfab_client_player_data_get_user_publisher_read_only_data(_optional,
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

