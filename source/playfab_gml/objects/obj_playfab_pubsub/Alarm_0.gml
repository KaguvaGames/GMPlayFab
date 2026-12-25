
///@description Sending Ping

if(pubsub_debug_logs)
	show_debug_message("[PubSub] Send ping")

var buff = buffer_create(1, buffer_grow, 1)
buffer_write(buff, buffer_text, json_stringify({ type: int64(6) }));
buffer_write(buff, buffer_u8, 30);
network_send_raw(signalR_socket, buff, buffer_tell(buff));
buffer_delete(buff)

alarm[0] = pings_period
