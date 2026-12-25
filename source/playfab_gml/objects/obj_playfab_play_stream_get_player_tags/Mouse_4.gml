
var _optional = new PlayFabClientPlayStreamGetPlayerTagsArgsOptional()
playfab_client_play_stream_get_player_tags(_optional,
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
	
