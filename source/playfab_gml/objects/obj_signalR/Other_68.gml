
if(async_load[?"socket"] != signalR_socket)
	exit

switch(async_load[? "type"])
{
	case network_type_connect:
		//if(signalr_debug_logs)
		//show_debug_message("[SignalR] network_type_connect")
	break

	case network_type_data:
		//if(signalr_debug_logs)
		//show_debug_message("[SignalR] network_type_data")
	break
	
	case network_type_non_blocking_connect:
	
		if(signalr_debug_logs)
			show_debug_message("[SignalR] network_type_non_blocking_connect")
		
		if(async_load[?"succeeded"])
		{
			callback_pubsub()
		}
		else
		{
			callback_failed()
			instance_destroy()
			exit
		}

	break
}
