
event_inherited();

text = "Android Notification Registration"

dialog_text = "Token:"
dialog_text_default = ""

dialog_func = function(str)
{
	var _requiered = new PlayFabClientPlatformSpecificAndroidDevicePushNotificationRegistrationArgsRequired()
	_requiered.DeviceToken = str
	playfab_client_platform_specific_android_device_push_notification_registration(_requiered,{},
		function(data)
		{
			demo_show(data)
			show_debug_message(data)
		},
		function(error)
		{
			demo_show(error)
			show_debug_message(data)
		})
}
