
event_inherited();

text = "Get User Publisher Data"

dialog_text = "PlayFabId"
dialog_text_default = playfab_get_playfab_id()

dialog_func = function(str)
	{
		var _optional = new PlayFabClientPlayerDataGetUserPublisherDataArgsOptional()
		_optional.PlayFabId = str
		playfab_client_player_data_get_user_publisher_data(_optional,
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

