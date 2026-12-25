
event_inherited();

text = "Get Data"


dialog_text = "Group Name:"
dialog_text_default = "MySharedGroup01"

dialog_func = function(msg)
{
	var _requiered = new PlayFabClientSharedGroupDataGetDataArgsRequired()
	_requiered.SharedGroupId = msg
	var _optionals = new PlayFabClientSharedGroupDataGetDataArgsOptional()
	_optionals.GetMembers = true
	playfab_client_shared_group_data_get_data(_requiered,_optionals,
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

