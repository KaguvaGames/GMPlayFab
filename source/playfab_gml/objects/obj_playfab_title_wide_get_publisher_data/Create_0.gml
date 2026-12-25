
event_inherited();

text = "Get Publisher Data"

dialog_text = "Key1,Key2,Key3,...,Kn"
dialog_text_default = ""

dialog_func = function(str)
	{
		var array = string_split(str,",")
		playfab_client_title_wide_data_management_get_publisher_data(array,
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
	}


