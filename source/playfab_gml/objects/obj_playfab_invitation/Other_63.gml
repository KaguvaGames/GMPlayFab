
show_debug_message($"Question! RECV {id} , {request}")
if(request == async_load[?"id"])
{
	if(!async_load[?"status"])
	{
		instance_destroy()
		exit
	}
	
	if(variable_instance_exists(id,"serializedNetworkDescriptor"))
	if(serializedNetworkDescriptor != "")
	{
		show_debug_message($"[INVITATION] Joining by serializedNetworkDescriptor {id}")
		//playfab_party_connect_to_network(serializedNetworkDescriptor)
		room_goto(rm_playfab_matchmaking_by_invitation)
		exit
	}
	
	if(variable_instance_exists(id,"connectionString"))
	if(connectionString != "")
	{
		show_debug_message($"[INVITATION] Joining by connectionString {id}")
		playfab_multiplayer_lobby_join_lobby({MemberEntity: playfab_get_login_data_entity_token().Entity, MemberData:{PlayFabId: playfab_get_playfab_id()},ConnectionString: connectionString},
			function(data)
			{
				show_debug_message("SUCCESS JOIN LOBBY")
				show_debug_message(data)
						
				instance_create_depth(0,0,0,obj_playfab_lobbies_lobbie,{ConnectionString: connectionString,LobbyId: data.data.LobbyId})
				room_goto(rm_playfab_matchmaking_lobbie)
				instance_destroy()
			},
			function(err)
			{
				show_debug_message("FAILED JOIN LOBBY")
				show_debug_message(err)
				instance_destroy()
			})
	}
}

