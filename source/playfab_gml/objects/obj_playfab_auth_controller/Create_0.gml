
function login_success(data)
{
	show_debug_message("Login Success")
	
	//TODO: should be internal
	obj_playfab_core.login_data = variable_clone(data.data)
	obj_playfab_core.login = true
	
	show_debug_message("login_data:")
	show_debug_message(obj_playfab_core.login_data)
	
	//initialized PlayFab Party in login
	show_debug_message("playfab_party_initialize")
	
	//Init PlayFab Party
	var result = playfab_party_initialize(PLAYFAB_TITLE_ID)
	
	show_debug_message($"Result: {playfab_party_last_error()}")
			
	var EntityToken = playfab_get_login_data_entity_token()
	playfab_party_create_local_user(
			EntityToken.Entity.Id,
			EntityToken.EntityToken
		)
			
			
	playfab_party_create_local_chat_control("en-US")
	playfab_party_local_chat_control_set_voice_audio_options(PartyVoiceAudioOptions.NOISE_SUPPRESSION)
	playfab_party_local_chat_control_set_transcription_options(
	
			PartyVoiceChatTranscriptionOptions.TRANSCRIBE_OTHER_CHAT_CONTROLS_WITH_MATCHING_LANGUAGES |
			PartyVoiceChatTranscriptionOptions.TRANSCRIBE_OTHER_CHAT_CONTROLS_WITH_NON_MATCHING_LANGUAGES |
			PartyVoiceChatTranscriptionOptions.TRANSLATE_TO_LOCAL_LANGUAGE |
			PartyVoiceChatTranscriptionOptions.TRANSCRIBE_SELF
		)
	//Delete/Comment if you don't need text to speech
	playfab_party_local_chat_control_populate_available_text_to_speech_profiles()

	show_debug_message("playfab id: " + playfab_get_playfab_id())
			
	if(os_type == os_android or os_type == os_ios)
	instance_create_depth(0,0,0,obj_playfab_regist_push_notification)
			
	room_goto(rm_playfab_menu)
}

function login_failed(error)
{
	locked = false
	demo_show("Login Error: " + json_stringify(error))
	show_debug_message("Login Error: " + json_stringify(error))
}