

if(locked)
	exit

locked = true

var map = os_get_info()
var udid = map[?"udid"]
ds_map_destroy(map)

if(os_android == os_type)
{
	var _optional = new PlayFabClientAuthLoginWithAndroidDeviceIdArgsOptional()
	_optional.AndroidDeviceId = udid
	_optional.CreateAccount = true
	playfab_client_auth_login_with_android_device_id(_optional,
			function(data){with(obj_playfab_auth_controller) login_success(data)},
			function(error){with(obj_playfab_auth_controller) login_failed(error)}
		)
}
else
if(os_ios == os_type)
{
	var _optional = new PlayFabClientAuthLoginWithIosDeviceIdArgsOptional()
	_optional.DeviceId = udid
	_optional.CreateAccount = true
	playfab_client_auth_login_with_ios_device_id(_optional,
			function(data){with(obj_playfab_auth_controller) login_success(data)},
			function(error){with(obj_playfab_auth_controller) login_failed(error)}
		)
}
else
{
	var _optional = new PlayFabClientAuthLoginWithCustomIdArgsOptional()
	_optional.CustomId = udid
	_optional.CreateAccount = true
	playfab_client_auth_login_with_custom_id(_optional,
			function(data){with(obj_playfab_auth_controller) login_success(data)},
			function(error){with(obj_playfab_auth_controller) login_failed(error)}
		)
}
