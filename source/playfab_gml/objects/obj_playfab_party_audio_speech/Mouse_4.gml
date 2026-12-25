
var count = playfab_party_local_chat_control_get_available_text_to_speech_profiles_count()

for(var i = 0 ; i < count ; i++)
{
	var struct = playfab_party_local_chat_control_get_available_text_to_speech_profiles(i)
	
	if(struct.languageCode == playfab_party_local_chat_control_get_language())
	{
		playfab_party_local_chat_control_set_text_to_speech_profile(0/*Narration*/,struct.identifier)
		playfab_party_local_chat_control_synthesize_text_to_speech(0/*Narration*/,"Hello World")
		break
	}
}

