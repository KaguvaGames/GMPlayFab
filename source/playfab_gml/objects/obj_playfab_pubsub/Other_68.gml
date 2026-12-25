
if(async_load[? "id"] != signalR_socket)
	exit

event_inherited()

//if(pubsub_debug_logs)
//show_debug_message("[PubSub] Networking Event: " + json_encode(async_load))

switch(async_load[? "type"])
{
	case network_type_connect:
	break
	
	case network_type_data:
		
		if(pubsub_debug_logs)
			show_debug_message("[PubSub] network_type_data")
		
		var buff = async_load[? "buffer"]
		
		var _str = buffer_read(buff, buffer_string);
		var _entries = string_split(_str, chr(30), true);
		for(var i = 0 ; i < array_length(_entries) ; i++)
		{
			var _entry = _entries[i]
			if(pubsub_debug_logs)
				show_debug_message("[PubSub] Entry:" + _entry);
			
			var struct = json_parse(_entry)
			if(!struct_exists(struct,"type"))//handshake....
			{
				//https://learn.microsoft.com/en-us/gaming/playfab/features/real-time-notifications/types/start-or-recover-session-request
				//https://github.com/dotnet/aspnetcore/blob/main/src/SignalR/docs/specs/HubProtocol.md
				var buff = buffer_create(1, buffer_grow, 1)
				buffer_write(buff, buffer_text, json_stringify({ type: int64(1), invocationId: start_or_recover_session_id, target: "StartOrRecoverSession", arguments: [ { traceParent:  traceparent_header} ] }));
				buffer_write(buff, buffer_u8, 30);
				network_send_raw(signalR_socket, buff, buffer_tell(buff));
				buffer_delete(buff);
				
				alarm[0] = 1;//start pings
				
				continue;
			}
			
			switch(struct.type)
			{
				case 1:
					
					if(struct_exists(update_callbacks,struct.arguments[0].topic))
					{
						var _func = struct_get(update_callbacks,struct.arguments[0].topic)
						_func(struct)
					}
					
				break
				
				case 3:
					//{"type":3,"invocationId":"start_session_id","result":{"newConnectionHandle":"1.Y2VudHJhbC11c35wdWJzdWItc2lnbmFsci1wcm9kLXdlc3R1czMtMDAyfmFnV0w3SGJmcU9rMUhkQzBYaFhOVlF0Qlo4c1E2MDI=","status":"success","traceId":"84678fd69ae13e41fce1333289bcf482"}}
					if(struct.invocationId == start_or_recover_session_id)
					{
						session_struct = struct.result
						callback_success(struct.result)
					}
					
				break
				
				case 6:
					//ping from server, we are ok
					alarm[1] = pings_disconection_period
				break
			}
		}
		
	break
	
	case network_type_non_blocking_connect:
	break
}
