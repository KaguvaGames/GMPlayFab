
function playfab_pubsub_create(_callback_success,_callback_failed, _callback_destroyed)
{
	return instance_create_depth(0,0,0,obj_playfab_pubsub,{callback_success: _callback_success,callback_failed: _callback_failed,callback_destroyed: _callback_destroyed})
}

function playfab_pubsub_destroy(pubsub)
{
	if(instance_exists(pubsub))
		instance_destroy(pubsub)
}

function playfab_pubsub_exists(pubsub)
{
	return instance_exists(pubsub)
}

function playfab_pubsub_is_ready(pubsub)
{
	return struct_exists(pubsub.session_struct,"newConnectionHandle")
}

function playfab_pubsub_get_connection_handle(pubsub)
{
	if(!instance_exists(pubsub))
		return ""
	
	if(struct_exists(pubsub.session_struct,"newConnectionHandle"))
		return pubsub.session_struct.newConnectionHandle
	else
		return ""
}

