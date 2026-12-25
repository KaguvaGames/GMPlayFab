
event_inherited();

text = "Write Character Event"

dialog_text = "CharacterId,EventName"
dialog_text_default = ""

dialog_func = function(str)
{
	var array = string_split(str,",")
	var CharacterId = array[0]
	var EventName = array[1]
	
	var _required = new PlayFabClientAnalyticsWriteCharacterEventArgsRequired()
	_required.CharacterId = CharacterId
	_required.EventName = EventName
	playfab_client_analytics_write_character_event(_required, {},
				function(data)
				{
					demo_show(data)
					show_debug_message(data)
				},
				function(err)
				{
					demo_show(err)
					show_debug_message(err)
				})
}
