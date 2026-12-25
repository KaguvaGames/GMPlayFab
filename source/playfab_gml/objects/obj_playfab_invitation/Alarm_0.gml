
if(playfab_is_logged_in())
{
	
	var _required = new PlayFabProfilesGetProfileArgsRequired()
	_required.Entity = invitingEntity
	playfab_profiles_get_profile(_required,{},
			function(data)
			{
				//demo_show(data)
				//show_debug_message(data)
				
				var PlayFabId = data.data.Profile.Lineage.MasterPlayerAccountId
				
				var _optional = new PlayFabClientAccountManagementGetPlayerProfileArgsOptional()
						_optional.PlayFabId = PlayFabId
						_optional.ProfileConstraints = {ShowDisplayName: true, ShowAvatarUrl: true}
						playfab_client_account_management_get_player_profile(_optional,
					function(data)
					{
						//demo_show(data)
						//show_debug_message(data)
						
						PlayerProfile = variable_clone(data.data.PlayerProfile)
						
						var name = "Anon"
						
						if(struct_exists(PlayerProfile,"DisplayName"))
							name = PlayerProfile.DisplayName
						
						
						request = show_question_async($"Invitation to join: {name}\nDo you want join?")
						show_debug_message($"[INVITATION] Question! {invitingEntity.Id} - {request}")
					},
					function(err)
					{
						//demo_show(err)
						//show_debug_message(err)
						instance_destroy()
					})
			},
			function(err)
			{
				//demo_show(err)
				//show_debug_message(err)
				instance_destroy()
			})
}
else
	alarm[0] = room_speed

