
event_inherited();

request = noone

text = "Add"

dialog_text = "PlayFabId:"
dialog_text_default = ""

dialog_func = function(str)
{
	//You should use at least one in optionals:
	//FriendEmail
	//FriendPlayFabId
	//FriendTitleDisplayName
	//FriendUsername
	var _required = new PlayFabClientFriendsAddArgsRequired()
	_required.PlayFabId = str
	playfab_client_friends_add(_required, {},
		function(data)
		{
			demo_show(data)
		},
		function(error)
		{
			demo_show(error)
		})
}
