
playfab_multiplayer_lobby_join_lobby({MemberEntity: playfab_get_login_data_entity_token().Entity,MemberData:{PlayFabId: playfab_get_playfab_id()},ConnectionString: ConnectionString},
	function(data)
	{
		show_debug_message("SUCCESS JOIN LOBBY")
		show_debug_message(data)
		
		instance_create_depth(0,0,0,obj_playfab_lobbies_lobbie,{ConnectionString: ConnectionString,LobbyId: LobbyId})
		room_goto(rm_playfab_matchmaking_lobbie)
	},
	function(err)
	{
		show_debug_message("FAILED JOIN LOBBY")
		show_debug_message(err)
	})

