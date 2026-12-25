
#macro pubsub_debug_logs false


if(pubsub_debug_logs)
	show_debug_message("[PubSub] Created")

url = $"{PLAYFAB_ENDPOINT}/PubSub/Negotiate?negotiateVersion=1&useAck=1"

//https://www.w3.org/TR/trace-context/#traceparent-header
traceparent_header = "00-84678fd69ae13e41fce1333289bcf482-22d157fb94ea4827-01"
start_or_recover_session_id = "start_session_id"

pings_period = game_get_speed(gamespeed_fps) * 5
pings_disconection_period = game_get_speed(gamespeed_fps) * 20

update_callbacks = {}

function pubsub_init()
{
	//{"type":3,"invocationId":"start_session_id","result":{"newConnectionHandle":"1.Y2VudHJhbC11c35wdWJzdWItc2lnbmFsci1wcm9kLXdlc3R1czMtMDAyfmFnV0w3SGJmcU9rMUhkQzBYaFhOVlF0Qlo4c1E2MDI=","status":"success","traceId":"84678fd69ae13e41fce1333289bcf482"}}
	session_struct = {}
}

pubsub_init()

callback_pubsub = function()
{
	if(pubsub_debug_logs)
	{
		show_debug_message("[PubSub] Connection SUCCESS")
		show_debug_message("[PubSub] Performing handshake")
	}
	
	var buff = buffer_create(1, buffer_grow, 1)
	buffer_write(buff, buffer_text, json_stringify({ protocol: "json", version: int64(1) }));
	buffer_write(buff, buffer_u8, 30);
	network_send_raw(signalR_socket, buff, buffer_tell(buff));
	buffer_delete(buff);
	
	alarm[0] = 1;//fast trigger
	alarm[1] = pings_disconection_period
}


event_inherited();
