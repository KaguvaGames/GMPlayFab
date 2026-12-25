
event_inherited();

text = "Create Group"


dialog_text = "Group Name:"
dialog_text_default = "MySharedGroup01"

dialog_func = function(msg)
{
	var _required = new PlayFabClientSharedGroupCreateSharedGroupArgsRequired()
	_required.SharedGroupId = msg
	playfab_client_shared_group_create_shared_group(_required, {},
				function(data)
				{
					demo_show(data)
					show_debug_message(data)
				},
				function(err)
				{
					demo_show(err)
					show_debug_message(err)
				}
			)
}

