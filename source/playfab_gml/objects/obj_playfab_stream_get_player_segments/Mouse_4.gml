
playfab_client_play_stream_get_player_segments(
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
	
