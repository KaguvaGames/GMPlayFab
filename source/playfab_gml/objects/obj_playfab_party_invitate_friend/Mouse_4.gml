
var _FunctionParameter = 
		{
			PlayFabId: PlayFabId,
			invitingEntity: playfab_get_login_data_entity_token().Entity,
		}

if(instance_number(obj_playfab_lobbies_lobbie))
{
	_FunctionParameter.connectionString = obj_playfab_lobbies_lobbie.lobby_struct.data.Lobby.ConnectionString
}
else
	_FunctionParameter.serializedNetworkDescriptor = playfab_party_network_get_network_descriptor()

//Notification
var _required = new PlayFabClientExecuteCloudScriptArgsRequired()
	_required.FunctionName = "PushNotification"
	var _optional = {FunctionParameter: _FunctionParameter}
	playfab_client_execute_cloud_script(_required, _optional,
		function(data)
		{
			demo_show(data)
			show_debug_message(data)
		},
		function(err)
		{
			demo_show(err)
			show_debug_message(err)
		}
	)

//In-Game
var _PlayFabId = PlayFabId
with(obj_playfab_lobbies_lobbie)
{
	playfab_client_account_management_get_account_info({PlayFabId: _PlayFabId},
		function(data)
		{
			AccountInfo = variable_clone(data)
			//show_debug_message(AccountInfo)
			//show_debug_message(AccountInfo.data.AccountInfo.PlayFabId)
			//show_debug_message(AccountInfo.data.AccountInfo.TitleInfo.TitlePlayerAccount)
			
			
			var lobbyId = /*obj_playfab_lobbies_lobbie.*/LobbyId
			var InviteeEntity = AccountInfo.data.AccountInfo.TitleInfo.TitlePlayerAccount
			var MemberEntity = playfab_get_login_data_entity_token().Entity
	
			//show_debug_message("lobbyId")
			//show_debug_message(lobbyId)
			//show_debug_message("InviteeEntity")
			//show_debug_message(InviteeEntity)
			//show_debug_message("MemberEntity")
			//show_debug_message(MemberEntity)

			playfab_multiplayer_lobby_invite_to_lobby({LobbyId: lobbyId, InviteeEntity: InviteeEntity, MemberEntity: MemberEntity}, {}, function(data)
				{
					//SUCCESS Find Lobbies: {"code":200.0,"status":"OK","data":{"Pagination":{"ContinuationToken":"","TotalMatchedLobbyCount":1.0},"Lobbies":[{"ConnectionString":"cv2:cb0e4142-9c16-4280-bdfb-c929e50134eb.r-20230509|154467|kv1:YgKolauOPWyvTSwMxaQxur6S0RdhpB0VkoXqg1xcj74=","CurrentPlayers":1.0,"MaxPlayers":32.0,"Owner":{"Id":"E9C0756DE6B6963B","Type":"title_player_account","TypeString":"title_player_account"},"MembershipLock":"Unlocked","LobbyId":"cb0e4142-9c16-4280-bdfb-c929e50134eb.r-20230509"}]}}
					demo_show("SUCCESS Invitation: " + json_stringify(data))
					show_debug_message("SUCCESS Invitation: " + json_stringify(data))
				},
				function(err)
				{
					demo_show(err)
					show_debug_message(err)
				})
			
		},
		function(error)
		{
			demo_show(error)
		})
}
				