
event_inherited();

text = "Vol:\n" + string(playfab_party_local_chat_control_get_audio_render_volume(entity_id)*100)

request = noone


dialog_text = "Vol"
dialog_text_default = ""

dialog_func = function(str)
{
	var vol = real(str)/100
	
	playfab_party_local_chat_control_set_audio_render_volume(entity_id,vol)
	text = "Vol:\n" + string(playfab_party_local_chat_control_get_audio_render_volume(entity_id)*100)
}


