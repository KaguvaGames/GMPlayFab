

//initialized in login
//show_debug_message("playfab_party_initialize")
//playfab_party_initialize(extension_get_option_value("PlayFab", "Title ID"))


playfab_party_set_callback_chat_control_created(function(data){
		var entity_id = data.entity_id
		playfab_party_local_chat_control_set_permissions(entity_id,
			//original permissions: 
			//PartyChatPermissionOptions.RECEIVE_AUDIO|PartyChatPermissionOptions.RECEIVE_TEXT|PARTY_CHAT_PERMISSION_OPTIONS.SEND_AUDIO
			//all permissions:
			PartyChatPermissionOptions.NONE|
			PartyChatPermissionOptions.SEND_MICROPHONE_AUDIO|
			PartyChatPermissionOptions.SEND_TEXT_TO_SPEECH_AUDIO|
			PartyChatPermissionOptions.SEND_AUDIO|
			PartyChatPermissionOptions.RECEIVE_MICROPHONE_AUDIO|
			PartyChatPermissionOptions.RECEIVE_TEXT_TO_SPEECH_AUDIO|
			PartyChatPermissionOptions.RECEIVE_AUDIO|
			PartyChatPermissionOptions.RECEIVE_TEXT
		)
})
