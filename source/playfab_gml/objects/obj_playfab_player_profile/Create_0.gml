
event_inherited();

AccountInfo = undefined
selected = false

PlayerProfile = {}

var _optional = new PlayFabClientAccountManagementGetPlayerProfileArgsOptional()
_optional.PlayFabId = PlayFabId
_optional.ProfileConstraints = {ShowDisplayName: true, ShowAvatarUrl: true, ShowCreated: true, ShowLastLogin: true}
playfab_client_account_management_get_player_profile(_optional,
	function(data)
	{
		//demo_show(data)
		//show_debug_message(data)
		
		PlayerProfile = variable_clone(data.data.PlayerProfile)
	},
	function(err)
	{
		//demo_show(err)
		//show_debug_message(err)
	})

