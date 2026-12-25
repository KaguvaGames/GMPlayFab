
event_inherited();

text = "Get Character Leaderboard"

dialog_text = "StatisticName"
dialog_text_default = ""

dialog_func = function(str)
{
	var _required = new PlayFabClientCharactersGetCharacterLeaderboardArgsRequired()
	_required.StartPosition = 0
	_required.StatisticName = str
	playfab_client_characters_get_character_leaderboard(_required, {},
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
