
var max_reads_per_step = 10
while(max_reads_per_step)
{
	var _package_size = playfab_party_read_message(buff_rx, 0)
	
	if(!_package_size)
		break
	
	buffer_seek(buff_rx,buffer_seek_start,0)
	var _hue = buffer_read(buff_rx,buffer_u8)//1
	var _x = buffer_read(buff_rx,buffer_f32)//4
	var _y = buffer_read(buff_rx,buffer_f32)//4
	instance_create_depth(_x,_y,0,obj_point,{hue: _hue})
	
	playfab_party_read_message_done()
	
	max_reads_per_step--
}



/////////////////Writing

if(!mouse_check_button(mb_left))
	exit

var buff_tx = buffer_create(64,buffer_fixed,1)

buffer_seek(buff_tx,buffer_seek_start,0)

buffer_write(buff_tx,buffer_u8,hue)//1
buffer_write(buff_tx,buffer_f32,mouse_x)//4
buffer_write(buff_tx,buffer_f32,mouse_y)//4


var options = PartySendMessageOptions.GUARANTEED_DELIVERY | PartySendMessageOptions.SEQUENTIAL_DELIVERY
playfab_party_endpoint_send_message(buff_tx,buffer_tell(buff_tx),options)


//For specific endpoints:
//var endpoints_struct = playfab_party_network_get_endpoints()
//if(!is_struct(endpoints_struct))
//	exit
////var endpoints = struct_get_names(endpoints_struct)
//playfab_party_endpoint_send_message_ext(endpoints, buff_tx, buffer_tell(buff_tx),options)

instance_create_depth(mouse_x,mouse_y,0,obj_point,{hue:hue})

buffer_delete(buff_tx)

hue ++

if(hue > 255)
	hue = 0

