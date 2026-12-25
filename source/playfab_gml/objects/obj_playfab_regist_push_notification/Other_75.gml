
if(async_load[?"permission_request_result"])
{
	if(async_load[?"android.permission.POST_NOTIFICATIONS"] == os_permission_granted)
		FirebaseCloudMessaging_GetToken()
	else
	{
		instance_destroy()
	}
}
