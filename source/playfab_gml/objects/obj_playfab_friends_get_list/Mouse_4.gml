
with(obj_playfab_friends_friend)
	instance_destroy()

playfab_client_friends_get_friends_list({},
	function(data)
	{
		//show_debug_message(data)
		//demo_show(data)
			
		var array_of_friends = data.data.Friends
		for(var a = 0 ; a < array_length(array_of_friends) ; a++)
		{
			instance_create_depth(700,150+a*100,depth,obj_playfab_friends_friend,{PlayFabId: array_of_friends[a].FriendPlayFabId})
		}
	},
	function(error)
	{
		demo_show(error)
	})

//playfab_client_friends_remove()
//playfab_client_friends_set_tags()
