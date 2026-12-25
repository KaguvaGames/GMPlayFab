
draw_set_halign(fa_left)
draw_set_valign(fa_left)

var _chat_indicator = ""
switch(playfab_party_local_chat_control_get_local_chat_indicator())
{
	case PartyLocalChatControlChatIndicator.AUDIO_INPUT_MUTED:
		_chat_indicator = "MUTED"
	break
	
	case PartyLocalChatControlChatIndicator.NO_AUDIO_INPUT:
		_chat_indicator = "NO_AUDIO_INPUT"
	break
	
	case PartyLocalChatControlChatIndicator.SILENT:
		_chat_indicator = "SILENT"
	break
	
	case PartyLocalChatControlChatIndicator.TALKING:
		_chat_indicator = "TALKING"
	break
}


draw_text(50,100,$"{playfab_party_local_user_get_entity_id()}--{playfab_get_playfab_id()}--{_chat_indicator}")


draw_text(50,140,$"{playfab_party_network_get_endpoints()}")

