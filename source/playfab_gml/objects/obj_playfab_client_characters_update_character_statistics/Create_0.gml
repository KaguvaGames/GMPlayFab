
event_inherited();

text = "Update Character Statistics"

dialog_text = "CharacterId"
dialog_text_default = ""

dialog_func = function(str)
{
	var _array = string_split(str,",")
	var CharacterId = _array[0]
	var KeyValues_array = []
	array_copy(KeyValues_array,0,_array,1,array_length(_array)-1)
	
	var CharacterStatistics = {}
	for(var a = 0 ; a < array_length(KeyValues_array) ; a += 2)
		struct_set(CharacterStatistics,KeyValues_array[a],int64(KeyValues_array[a+1]))
	
	var _required = new PlayFabClientCharactersUpdateCharacterStatisticsArgsRequired()
	_required.CharacterId = CharacterId
	var _optional = new PlayFabClientCharactersUpdateCharacterStatisticsArgsOptional()
	playfab_client_characters_update_character_statistics(_required, {CharacterStatistics: CharacterStatistics},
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
