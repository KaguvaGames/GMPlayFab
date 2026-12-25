
event_inherited();

text = "iOS Notification Registration"

dialog_text = "Token:"
dialog_text_default = ""

dialog_func = function(str)
{
	var _requiered = new PlayFabClientPlatformSpecificRegisterForIosPushNotificationArgsRequired()
	_requiered.DeviceToken = str
	playfab_client_platform_specific_register_for_ios_push_notification(_requiered,{},
		function(data)
		{
			demo_show(data)
			show_debug_message(data)
		},
		function(error)
		{
			demo_show(error)
			show_debug_message(error)
		})


}