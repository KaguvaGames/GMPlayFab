
draw_set_valign(fa_left)
draw_set_halign(fa_left)


var _chat_indicator = ""
switch(playfab_party_local_chat_control_get_chat_indicator(entity_id))
{
	case PartyChatControlChatIndicator.INCOMING_COMMUNICATIONS_MUTED:
		_chat_indicator = /*INCOMING_*/"COMMUNICATIONS_MUTED"
	break
	case PartyChatControlChatIndicator.INCOMING_VOICE_DISABLED:
		_chat_indicator = /*INCOMING_*/"VOICE_DISABLED"
	break
	case PartyChatControlChatIndicator.NO_REMOTE_INPUT:
		_chat_indicator = "NO_REMOTE_INPUT"
	break
	case PartyChatControlChatIndicator.REMOTE_AUDIO_INPUT_MUTED:
		_chat_indicator = /*REMOTE_*/"AUDIO_INPUT_MUTED"
	break
	case PartyChatControlChatIndicator.SILENT:
		_chat_indicator = "SILENT"
	break
	case PartyChatControlChatIndicator.TALKING:
		_chat_indicator = "TALKING"
	break	
}

var _str_connection_type = ""
switch(connectionType)
{
	case PartyDeviceConnectionType.RELAY_SERVER:
		_str_connection_type = "SERVER"
	break
	case PartyDeviceConnectionType.DIRECT_PEER_CONNECTION:
		_str_connection_type = "P2P"
	break
}

var str_os = "UNKNOWN"
switch(os)
{
	case os_windows: str_os = "WINDOWS" break
	case os_android: str_os = "ANDROID" break
	case os_ios: str_os = "IOS" break
	case os_macosx: str_os = "MACOS" break
}

var str_ready = ready?"READY":"WAITING"

draw_text(x,y,$"{extras}--{str_os}--{str_ready}\n{entity_id}--{PlayFabId}--{_str_connection_type}--{_chat_indicator}")

