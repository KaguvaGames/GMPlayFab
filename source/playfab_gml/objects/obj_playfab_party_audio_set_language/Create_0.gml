
event_inherited();

text = playfab_party_local_chat_control_get_language()

dialog_text = "Language"
dialog_text_default = text

dialog_func = function(str)
{
	playfab_party_local_chat_control_set_language(str)
	show_debug_message("playfab_party_local_chat_control_set_language: " + string(playfab_party_last_error()))
}


playfab_party_set_callback_set_language_completed(function(data){
		demo_show(data)
	})

