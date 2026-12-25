
playfab_multiplayer_lobby_find_lobbies({},function(data)
	{
		//SUCCESS Find Lobbies: {"code":200.0,"status":"OK","data":{"Pagination":{"ContinuationToken":"","TotalMatchedLobbyCount":1.0},"Lobbies":[{"ConnectionString":"cv2:cb0e4142-9c16-4280-bdfb-c929e50134eb.r-20230509|154467|kv1:YgKolauOPWyvTSwMxaQxur6S0RdhpB0VkoXqg1xcj74=","CurrentPlayers":1.0,"MaxPlayers":32.0,"Owner":{"Id":"E9C0756DE6B6963B","Type":"title_player_account","TypeString":"title_player_account"},"MembershipLock":"Unlocked","LobbyId":"cb0e4142-9c16-4280-bdfb-c929e50134eb.r-20230509"}]}}
		//demo_show("SUCCESS Find Lobbies: " + json_stringify(data))
		show_debug_message("SUCCESS Find Lobbies: " + json_stringify(data))
		
		for(var i = 0 ; i < array_length(data.data.Lobbies) ; i++)
		{
			instance_create_depth(500,300+i*120,0,obj_playfab_lobbies_select_lobbie,data.data.Lobbies[i])
		}
	},
	function(err)
	{
		show_debug_message(err)
	})
				