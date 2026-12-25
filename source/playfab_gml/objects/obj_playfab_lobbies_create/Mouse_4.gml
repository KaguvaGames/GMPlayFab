
var _required = new PlayFabMultiplayerLobbyCreateLobbyArgsRequired()
_required.MaxPlayers = 32
_required.Owner = obj_playfab_core.login_data.EntityToken.Entity
_required.UseConnections = true
_required.Members = [{MemberEntity: obj_playfab_core.login_data.EntityToken.Entity,MemberData:{PlayFabId: playfab_get_playfab_id()}}]
var _optional = new PlayFabMultiplayerLobbyCreateLobbyArgsOptional()
playfab_multiplayer_lobby_create_lobby(_required, _optional,
	function(data)
	{
		show_debug_message("SUCCESS CREATE LOBBY: " + json_stringify(data))
		
		instance_create_depth(0,0,0,obj_playfab_lobbies_lobbie,data.data)
		room_goto(rm_playfab_matchmaking_lobbie)

	}, function(err)
		{
			show_debug_message("FAILED CREATE LOBBY")
			show_debug_message(err)
		})