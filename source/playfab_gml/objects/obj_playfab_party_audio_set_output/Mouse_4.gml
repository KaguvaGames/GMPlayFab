
index++

if(index >= array_length(values))
	index = 0

playfab_party_local_chat_control_set_audio_output(values[index],"")

text = text_base + ": " + values_str[index]

