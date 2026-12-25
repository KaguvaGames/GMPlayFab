
event_inherited();

text = "Get Leaderboard Around Character"

dialog_text = "CharacterId,StatisticName"
dialog_text_default = ""

dialog_func = function(str)
{
	var array = string_split(str,",")
	CharacterId = array[0]
	StatisticName = array[1]
	var _required = new PlayFabClientCharactersGetLeaderboardAroundCharacterArgsRequired()
	_required.CharacterId = CharacterId
	_required.StatisticName = StatisticName
	playfab_client_characters_get_leaderboard_around_character(_required, {},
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
