
event_inherited();

text = "Get Character Statistics"

dialog_text = "CharacterId"
dialog_text_default = ""

dialog_func = function(str)
{
	playfab_client_characters_get_character_statistics(str,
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
