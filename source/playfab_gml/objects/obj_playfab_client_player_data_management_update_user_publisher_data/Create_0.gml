
event_inherited();

text = "Update User Publisher Data"

dialog_text = "key1,value1,key2,value2...keyN,valueN"
dialog_text_default = "Key,Value"

dialog_func = function(str)
	{
		var _array = string_split(str,",")
		var _struct = {}
		for(var i = 0 ; i < array_length(_array) ; i+=2)
			struct_set(_struct,_array[i],_array[i+1])
		
		var _required = new PlayFabClientPlayerDataUpdateUserPublisherDataArgsRequired()
		_required.Data = _struct

		playfab_client_player_data_update_user_publisher_data(_required, {},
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

