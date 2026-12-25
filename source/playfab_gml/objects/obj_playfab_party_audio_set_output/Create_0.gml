
event_inherited();

index = 0

values = [
		PartyAudioDeviceSelectionType.NONE,
		PartyAudioDeviceSelectionType.SYSTEM_DEFAULT,
		PartyAudioDeviceSelectionType.MANUAL,
		PartyAudioDeviceSelectionType.PLATFORM_USER_DEFAULT,
	]


values_str = [
		"NONE",
		"SYSTEM_DEFAULT",
		"MANUAL",
		"PLATFORM_USER_DEFAULT",
	]
	
text_base = "Output"

text = text_base + ": " + values_str[index]