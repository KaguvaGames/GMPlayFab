
hue = irandom(255)


buff_rx = buffer_create(1024,buffer_fixed,1)


playfab_party_set_callback_endpoint_created(function(data){
		var struct = data.endpoint	
		show_debug_message($"Endpoint Created: {data}")
	})

playfab_party_set_callback_endpoint_destroyed(function(data){
		show_debug_message($"Endpoint Destroyed: {data}")
	})
	
playfab_party_set_callback_network_destroyed(function(data){
		show_debug_message($"Network Destroyed: {data}")
	})
	
playfab_party_set_callback_leave_network_completed(function(data){
		show_debug_message($"Network Leave: {data}")
	})

playfab_party_set_callback_voice_chat_transcription_received(function(data){
		show_debug_message($"VoiceChat Transcription: {data}")
	})

playfab_party_set_callback_chat_text_received(function(data){
		show_debug_message($"Chat Text Received: {data}")
	})


