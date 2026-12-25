
for(var i = 0 ; i < array_length(lobby_struct.data.Lobby.Members) ; i++)
if("" == lobby_struct.data.Lobby.Members[i].PubSubConnectionHandle)
{
	//Kickout inactive members.....
	var _MemberEntity = {}
	_MemberEntity.Id = lobby_struct.data.Lobby.Members[i].MemberEntity.Id
	_MemberEntity.Type = lobby_struct.data.Lobby.Members[i].MemberEntity.Type
	playfab_multiplayer_lobby_remove_member(false,{MemberEntity: _MemberEntity,LobbyId: LobbyId},
		function(_struct)
		{
			demo_show("Remove Member Success")
		},
		function(err)
		{
			demo_show("Remove Member Failed: " + string(err))
			show_debug_message("Remove Member Failed: " + string(err))
		})
}

