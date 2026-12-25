
DisplayName = ""
//AvatarUrl = ""
spr = noone

//https://learn.microsoft.com/en-us/rest/api/playfab/client/account-management/get-player-combined-info?view=playfab-rest#getplayercombinedinforequestparams
var _optional = new PlayFabClientAccountManagementGetPlayerProfileArgsOptional()
_optional.PlayFabId = PlayFabId
_optional.ProfileConstraints = {ShowDisplayName: true, ShowAvatarUrl: true}
playfab_client_account_management_get_player_profile(_optional,
			function(data)
			{
				show_debug_message(data)
				if(struct_exists(data.data.PlayerProfile,"DisplayName"))
					DisplayName = data.data.PlayerProfile.DisplayName
				
				if(struct_exists(data.data.PlayerProfile,"AvatarUrl"))
				{
					AvatarUrl = data.data.PlayerProfile.AvatarUrl
					spr = sprite_add(AvatarUrl,0,0,0,0,0)
				}
			},
			function(err)
			{
				//demo_show(err)
				show_debug_message(err)
			})

