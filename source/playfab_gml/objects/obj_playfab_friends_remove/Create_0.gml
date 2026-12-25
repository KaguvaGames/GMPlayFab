
event_inherited();

text = "Remove"

dialog_text = "PlayFabId:"
dialog_text_default = ""

dialog_func = function(str)
{
	playfab_client_friends_remove(str, str,
		function(data)
		{
			demo_show(data)
			show_debug_message(data)
		},
		function(error)
		{
			demo_show(error)
		})
}
