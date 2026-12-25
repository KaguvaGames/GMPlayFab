
event_inherited();

text = "Get Download URL"

dialog_text = "Key"
dialog_text_default = ""

dialog_func = function(str)
{
	var _required = new PlayFabClientContentGetDownloadUrlArgsRequired()
	_required.Key = str
	playfab_client_content_get_download_url(_required, {},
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
