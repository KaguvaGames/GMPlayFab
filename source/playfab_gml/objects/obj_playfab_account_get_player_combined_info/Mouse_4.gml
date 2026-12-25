
//https://learn.microsoft.com/en-us/rest/api/playfab/client/account-management/get-player-combined-info?view=playfab-rest#getplayercombinedinforequestparams
var _required = new PlayFabClientAccountManagementGetPlayerCombinedInfoArgsRequired()
var _optional = new PlayFabClientAccountManagementGetPlayerCombinedInfoArgsOptional()
_optional.GetTitleData = true
_optional.GetUserData = true
_optional.GetPlayerStatistics = true
playfab_client_account_management_get_player_combined_info(_required, _optional,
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

