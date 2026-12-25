
#macro signalr_debug_logs false

function signalR_clean_up()
{
	if(signalr_debug_logs)
		show_debug_message("[SignalR] Clean up")
	
	if(variable_instance_exists(id,"signalR_socket"))
	if(!is_undefined(signalR_socket))
		network_destroy(signalR_socket)
}

function signalR_init()
{
	signalR_clean_up()
	
	request_negotiate = noone

	signalR_socket = undefined
	accessToken = noone
	connection_struct = {}
	
	var aux_url_split_1 = string_split(url,"?")
	var aux_url_split_2 = string_split(aux_url_split_1[0],"//")
	parameters = aux_url_split_1[1]
	base = aux_url_split_2[1]
	base = string_replace(base,"/Negotiate","")
	base = string_replace(base,"//","/")
	
	base_original = base
	
	redirection_url = ""
}

signalR_init()

function start_request_negotiate(base,parameters,accessToken = undefined)
{	
	var _header_map = ds_map_create();
	_header_map[? "Content-Type"] = "application/json"
	_header_map[? "X-EntityToken"] = obj_playfab_core.login_data.EntityToken.EntityToken
	
	if(!is_undefined(accessToken))
		_header_map[? "Authorization"] = "Bearer " + accessToken
	
	var final_url = base+"/Negotiate"+"?"+parameters
	
	final_url = string_replace(final_url,"//","/")
	
	final_url = "https://" + final_url
	
	if(signalr_debug_logs)
	{
		show_debug_message("[SignalR] Request Negotiate")
		//show_debug_message("[SignalR]" + final_url)
		//show_debug_message("[SignalR]" + json_encode(_header_map))
	}
	
	request_negotiate = http_request(final_url, "POST", _header_map, "")
	
	ds_map_destroy(_header_map)
}

start_request_negotiate(base,parameters)

////////////////////


function start_websocket_connection(_id = undefined)
{
	if(signalr_debug_logs)
		show_debug_message("[SignalR] Start with WebSocket!!!")
	
	var _url = string_replace(redirection_url, "https://", "wss://");
	_url += 
	"&version=1" +
	"&protocol=json" +
	"&access_token=" + accessToken
	
	if(!is_undefined(_id))
		_url += "&id=" + _id
	
	if(signalr_debug_logs)
		show_debug_message("[SignalR] websocket_url: " + _url)
	
	if (is_undefined(signalR_socket))
		signalR_socket = network_create_socket(network_socket_wss)
	else
	{
		if(signalr_debug_logs)
			show_debug_message("[SignalR] Failed to create new socket, socket already exists!");
		return(-1);
	}
	
	// make sure the socket was successfully created
	if (signalR_socket < 0)
	{
		network_destroy(signalR_socket);
		signalR_socket = undefined;
		if(signalr_debug_logs)
			show_debug_message("[SignalR] Failed to create WS socket");
		return(-1);
	}
	else
	{
		if(signalr_debug_logs)
			show_debug_message("[SignalR] WS Socket created, attempting to connect...");
	}
	
	if(signalr_debug_logs)
		show_debug_message("[SignalR] Connecting WebSocket")
	
	network_connect_raw_async(signalR_socket, _url, 443)
}
