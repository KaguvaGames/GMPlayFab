
if(async_load[? "type"] == "Notification_Local")
{
	show_debug_message("Notification_Local: " + json_encode(async_load))
	
	// At this point a notification has been fired.
	// We are now able to access all its parameters.
	show_debug_message("notification_id: " + async_load[? "id"]);
	show_debug_message("notification_title: " + async_load[? "title"]);
	show_debug_message("notification_message: " + async_load[? "message"]);
	show_debug_message("notification_data: " + async_load[? "data"]);
}


if(async_load[?"type"] == "Notification_Remote")
{
	demo_show(" Notification_Remote: " + json_encode(async_load))
	show_debug_message(" Notification_Remote: " + json_encode(async_load))
	
	//iterate the async_load to get all the keys
	//be carful, iOS and android have have different extra key/values
	//var key = ds_map_find_first(async_load)
	//while(!is_undefined(key))
	//{
	//	show_debug_message(key + " -> " + string(async_load[?key]))
	//	var key = ds_map_find_next(async_load,key)
	//}
		
	//Or directly check if your data key exits and get the data 
	if(ds_map_exists(async_load,"invitingEntity") and
		(ds_map_exists(async_load,"serializedNetworkDescriptor") or ds_map_exists(async_load,"connectionString")))
	{
		var invitingEntity = json_parse(async_load[?"invitingEntity"])
		
		if(ds_map_exists(async_load,"serializedNetworkDescriptor"))
		{
			var serializedNetworkDescriptor = async_load[?"serializedNetworkDescriptor"]		
			instance_create_depth(0,0,0,obj_playfab_invitation,{serializedNetworkDescriptor: serializedNetworkDescriptor, invitingEntity: invitingEntity})
		}
		else if(ds_map_exists(async_load,"connectionString"))
		{
			var connectionString = async_load[?"connectionString"]
			instance_create_depth(0,0,0,obj_playfab_invitation,{connectionString: connectionString, invitingEntity: invitingEntity})
		}
	}
}


