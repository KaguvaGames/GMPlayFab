
event_inherited();

text = "Get All Users"

dialog_text = ""
dialog_text_default = ""

dialog_func = function(str)
{
	var _optional = new PlayFabClientCharactersGetAllUsersCharactersArgsOptional()
	playfab_client_characters_get_all_users_characters(_optional,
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
