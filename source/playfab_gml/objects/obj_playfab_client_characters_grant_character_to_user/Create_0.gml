
event_inherited();

text = "Grant Character To User"

dialog_text = ""
dialog_text_default = ""

dialog_func = function(str)
{
	var _array = string_split(str,",")
	var CharacterName = _array[0]
	var ItemId = _array[1]
	var _required = new PlayFabClientCharactersGrantCharacterToUserArgsRequired()
	_required.CharacterName = CharacterName
	_required.ItemId = ItemId
	playfab_client_characters_grant_character_to_user(_required, {},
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
