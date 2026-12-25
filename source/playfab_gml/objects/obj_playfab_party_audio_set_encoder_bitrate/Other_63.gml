
if(async_load[?"id"] == request)
if (async_load[?"status"])
{
	var str = async_load[?"value"];
	playfab_party_local_chat_control_set_audio_encoder_bitrate(str)
	show_debug_message("playfab_party_local_chat_control_set_audio_encoder_bitrate: " + string(playfab_party_last_error()))
}
