
event_inherited();

text = "Send\nMsg"

dialog_text = "Message:"
dialog_text_default = ""

dialog_func = function(msg)
{
	
	var _array_endpoint = []
	with(obj_playfab_party_endpoint_chat_control_not_send_text)
	if(!locked)
		array_push(_array_endpoint,entity_id)
	
	show_debug_message(_array_endpoint)
	playfab_party_local_chat_control_send_text(_array_endpoint,msg)
	show_debug_message("Send Msg: " +  playfab_party_get_error_message(playfab_party_last_error()))
	
	with(obj_playfab_party_game)
		func_add_to_chat_me(msg)
}
