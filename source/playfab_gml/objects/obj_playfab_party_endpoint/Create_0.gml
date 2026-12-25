
//show_debug_message("Endpoint Created: " + entity_id)

ping = 0
ready = false
//os = os_unknown
priority = 0

slaves = []

var step = 100
var _x = x + 20
var _y = y + 100
array_push(slaves,instance_create_depth(_x,_y,0,obj_playfab_party_endpoint_chat_control_volume,{entity_id:entity_id}))
_x += step
array_push(slaves,instance_create_depth(_x,_y,0,obj_playfab_party_endpoint_chat_control_text_mute,{entity_id:entity_id}))
_x += step
array_push(slaves,instance_create_depth(_x,_y,0,obj_playfab_party_endpoint_chat_control_mute,{entity_id:entity_id}))
_x += step
array_push(slaves,instance_create_depth(_x,_y,0,obj_playfab_party_endpoint_chat_control_not_send_text,{entity_id:entity_id}))
_x += step
array_push(slaves,instance_create_depth(_x,_y,0,obj_playfab_party_endpoint_chat_control_not_send_data,{entity_id:entity_id}))
_x += step
array_push(slaves,instance_create_depth(_x,_y,0,obj_playfab_party_endpoint_add_friend,{entity_id:entity_id,PlayFabId: PlayFabId}))
//Not implemented?!
//_x += 100
//instance_create_depth(_x,_y,0,obj_playfab_party_chat_control_kick,{entity_id:entity_id})



function update_pos()
{
	var pos = 0
	for(var a = 0 ; a < instance_number(object_index) ; a++)
	{
		if(id == instance_find(object_index,a))
		{
			pos = a
			break
		}
	}
	var Ystart = 180
	y = Ystart+pos*150
	
	for(var a = 0 ; a < array_length(slaves) ; a++)
	{
		slaves[a].y = y + 100;
	}
}
