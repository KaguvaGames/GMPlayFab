
var _required = new PlayFabClientExecuteCloudScriptArgsRequired()
_required.FunctionName = "CodeRead"
var _optional = {FunctionParameter: {code: lobby_struct.data.Lobby.ConnectionString}}
playfab_client_execute_cloud_script(_required, _optional,
		function(data)
		{
			playfab_party_connect_to_network(data.data.FunctionResult)
		},
		function(err)
		{
			alarm[1] = room_speed
		}
	)
