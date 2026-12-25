
event_inherited();

text = "Get Leaderboard For User Characters"

dialog_text = "StatisticName"
dialog_text_default = ""

dialog_func = function(str)
{
	var _required = new PlayFabClientCharactersGetLeaderboardForUserCharactersArgsRequired()
	_required.StatisticName = str
	playfab_client_characters_get_leaderboard_for_user_characters(_required, {},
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
