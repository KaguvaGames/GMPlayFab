
event_inherited();

text = "Update"

dialog_text = "CharacterId and Keys/Values"
dialog_text_default = "CharacterId,Key1,Value1,Key2,Value2,..KeyN,ValueN"

dialog_func = function(str)
{
	var _array = string_split(str,",")
	var CharacterId = _array[0]
	var KeyValues_array = []
	array_copy(KeyValues_array,0,_array,1,array_length(_array)-1)
	
	var KeyValues = {}
	for(var a = 0 ; a < array_length(KeyValues_array) ; a += 2)
		struct_set(KeyValues,KeyValues_array[a],KeyValues_array[a+1])
	
	var _required = new PlayFabClientCharacterDataUpdateArgsRequired()
	_required.CharacterId = str
	var _optional = {Data: KeyValues}
	playfab_client_character_data_update(_required, _optional,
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
