
event_inherited();

text = "Update Avatar Url"

dialog_text = "Image URL"
dialog_text_default = "https://kaguva.com/GM.png"

dialog_func = function(str){

	var _required = new PlayFabClientAccountManagementUpdateAvatarUrlArgsRequired()
	_required.ImageUrl = str
	playfab_client_account_management_update_avatar_url(_required,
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
}

