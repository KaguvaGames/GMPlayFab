
switch(async_load[? "type"])
{
	case "FirebaseCloudMessaging_GetToken":
		
		if(async_load[?"success"])
		{
			//show_debug_message("FCM token: " + async_load[?"value"])
			var FCM_token = async_load[?"value"]
			show_debug_message("fmc_token: " + FCM_token)
			
			if(os_android == os_type)
			{
				var _requiered = new PlayFabClientPlatformSpecificAndroidDevicePushNotificationRegistrationArgsRequired()
				_requiered.DeviceToken = FCM_token
				var _optionals = new PlayFabClientPlatformSpecificAndroidDevicePushNotificationRegistrationArgsOptional()
				_optionals.ConfirmationMessage = true
				_optionals.SendPushNotificationConfirmation = true
				playfab_client_platform_specific_android_device_push_notification_registration(_requiered,_optionals,
					function(data)
					{
						show_debug_message("notification_registration: " + json_stringify(data))
						//show_debug_message(data)
						instance_destroy()
					},
					function(error)
					{
						//demo_show(error)
						//show_debug_message(data)
						instance_destroy()
					})
			}
			
			if(os_ios == os_type)
				apple_push_notification_register_for_remote_notifications()
			//if(os_ios == os_type)
			//playfab_client_platform_specific_register_for_ios_push_notification(FCM_token,{},
			//	function(data)
			//	{
			//		show_debug_message("notification_registration: " + json_stringify(data))
			//		instance_destroy()
			//		//show_debug_message(data)
			//	},
			//	function(error)
			//	{
			//		demo_show(error)
			//		instance_destroy()
			//		//show_debug_message(error)
			//	})
		}
		else
		{
			show_debug_message("FCM token: FAILED")
			instance_destroy()
		}
		
	break
	// @triggered by LocalPushNotification_iOS_Permission_Status()
	case "LocalPushNotification_iOS_Permission_Status":
		
		// At the point we have just complete the status request we can cach the return value
		iOS_permission_status =  async_load[? "value"];
		switch(iOS_permission_status)
		{
			case LocalPushNotification_iOS_Permission_Status_Authorized:
				// At this point we know we have been authorized to deliver notifications to the user.
					FirebaseCloudMessaging_GetToken()
				break;
			
			case LocalPushNotification_iOS_Permission_Status_Denied:
				// At this point we know we have been denided to deliver notifications to the user.
				instance_destroy()
				break;
			
			case LocalPushNotification_iOS_Permission_Status_NotDetermined:
				// At this point we know we haven't requested for permissions just yet
				// We use this logic to request for the permission the function below doesn't return
				// any value but triggers an Async Push Notification Event of the same 'type' value.
				LocalPushNotification_iOS_Permission_Request();
				instance_destroy()
				break;
		}
		
		break;
	
	// @triggered by LocalPushNotification_iOS_Permission_Request()
	case "LocalPushNotification_iOS_Permission_Request":
	
		// Early exit if the request was not successful
		if (!async_load[?"success"]) {instance_destroy() break;}
		
		// The 'value' key contains either the value: 0 - Permission was denied; 1 - Permission was granted
		if(async_load[?"value"])
		{
			// At this point we know we have been authorized to deliver notifications to the user.
			iOS_permission_status = LocalPushNotification_iOS_Permission_Status_Authorized;
			FirebaseCloudMessaging_GetToken()
		}
		else
		{
			// At this point we know we have been denided to deliver notifications to the user.
			iOS_permission_status = LocalPushNotification_iOS_Permission_Status_Denied;
			instance_destroy()
		}
		break;
		
		case "apple_push_notification_register_for_remote_notifications":
			if(async_load[?"success"])
			{
				var device_token = async_load[?"device_token"]
				//device_token = string_upper(device_token)
				
				show_debug_message("device_token: " + device_token)
				
				var _requiered = new PlayFabClientPlatformSpecificRegisterForIosPushNotificationArgsRequired()
				_requiered.DeviceToken = device_token
				var _optionals = new PlayFabClientPlatformSpecificRegisterForIosPushNotificationArgsOptional()
				_optionals.ConfirmationMessage = "confirmation"
				_optionals.SendPushNotificationConfirmation = true
				playfab_client_platform_specific_register_for_ios_push_notification(_requiered,_optionals,
					function(data)
					{
						demo_show(data)
						show_debug_message("notification_registration: " + json_stringify(data))
						show_debug_message(data)
						instance_destroy()
					},
					function(error)
					{
						demo_show(error)
						show_debug_message(error)
						instance_destroy()
					})
			}
		break
}
