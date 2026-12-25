
event_inherited();

text = "Add Generic Id"


dialog_text = "Custom Id:"
dialog_text_default = ""

dialog_func = function(str)
{
	var _required = new PlayFabClientAccountManagementAddGenericIdArgsRequired()
	_required.GenericId = str
	playfab_client_account_management_add_generic_id(_required,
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

