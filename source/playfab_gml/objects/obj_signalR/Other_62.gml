
if(request_negotiate != async_load[? "id"])
	exit

//if(signalr_debug_logs)
	//show_debug_message("[SignalR] HTTP: " + json_encode(async_load))

if(async_load[?"status"] == 1 or async_load[?"status"] == -1)
{
	callback_failed()
	instance_destroy()
	exit
}

if(async_load[?"status"] == 0)
{
	var _http_status = async_load[? "http_status"];
	
	if(_http_status >= 200 && _http_status < 300)
	{
		var struct = json_parse(async_load[?"result"])
		
		//Redirection
		if(struct_exists(struct,"accessToken") and struct_exists(struct,"url"))
		{
			if(signalr_debug_logs)
				show_debug_message("[SignalR] Negotiation ReDirection")
			
			var aux_url_split_1 = string_split(struct.url,"?")
			var aux_url_split_2 = string_split(aux_url_split_1[0],"//")
			
			parameters = aux_url_split_1[1] + "&negotiateVersion=1"
			base = aux_url_split_2[1]
			base = string_replace(base,"/Negotiate","")
			accessToken = struct.accessToken
			redirection_url = struct.url
			
			if(signalr_debug_logs)
				show_debug_message("[SignalR] Negotiation Success Response")
			start_request_negotiate(base,parameters,accessToken)
			
			//start_websocket_connection()
		}
		else
		if(struct_exists(struct,"negotiateVersion") and 
			struct_exists(struct,"connectionId") and
			struct_exists(struct,"connectionToken") and
			struct_exists(struct,"availableTransports")
			)
		{
			if(signalr_debug_logs)
				show_debug_message("[SignalR] Negotiation Success")
			connection_struct = struct
			start_websocket_connection(struct.connectionToken)
		}
		else
		{
			if(signalr_debug_logs)
			{
				show_debug_message("[SignalR] Unknown")
				show_debug_message(json_encode(async_load,true))
			}
			
			instance_destroy()
			callback_failed()
		}
	}
	else
	{
		if(signalr_debug_logs)
		{
			show_debug_message("[SignalR] HTTP ERROR")
			show_debug_message(json_encode(async_load,true))
		}
		
		instance_destroy()
		callback_failed()
	}
}
else
{
}

