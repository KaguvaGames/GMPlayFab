
if(playfab_is_logged_in())
	pubsub_ins = playfab_pubsub_create(callback_success,callback_failed,callback_destroyed)	
else
	alarm[0] = room_speed

