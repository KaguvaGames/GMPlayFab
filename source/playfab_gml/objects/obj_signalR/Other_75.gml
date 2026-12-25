
//show_
if(async_load[?"event_type"] == "onResume")
{
	if(signalr_debug_logs)
		show_debug_message("[SignalR] onResume")
	
	//Ok, The most possible it's that we got disconectec
	//lest destroy and try reconnect....
	instance_destroy()
}

