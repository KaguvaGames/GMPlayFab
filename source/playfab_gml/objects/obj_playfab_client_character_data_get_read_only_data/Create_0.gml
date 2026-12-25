
event_inherited();

text = "Get Read Only Data"

dialog_text = "CharacterId and Keys"
dialog_text_default = "CharacterId,Key1,Key2..KeyN"

dialog_func = function(str)
{
	var _array = string_split(str,",")
	var CharacterId = _array[0]
	var Keys = []
	array_copy(Keys,0,_array,1,array_length(_array)-1)
	
	var _required = new PlayFabClientCharacterDataGetReadOnlyDataArgsRequired()
	_required.CharacterId = CharacterId
	var _optional = new PlayFabClientCharacterDataGetReadOnlyDataArgsOptional()
	_optional.Keys = Keys
	playfab_client_character_data_get_read_only_data(_required, _optional,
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
