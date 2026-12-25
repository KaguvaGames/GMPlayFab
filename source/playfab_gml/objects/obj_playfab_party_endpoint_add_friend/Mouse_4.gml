	//You should use at least one in optionals:
	//FriendEmail
	//FriendPlayFabId
	//FriendTitleDisplayName
	//FriendUsername
	var _optional = new PlayFabClientFriendsAddArgsOptional()
	_optional.FriendPlayFabId = PlayFabId
	playfab_client_friends_add(_optional,
		function(data)
		{
			demo_show(data)
		},
		function(error)
		{
			demo_show(error)
		})