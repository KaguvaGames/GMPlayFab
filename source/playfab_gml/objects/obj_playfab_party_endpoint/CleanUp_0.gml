
show_debug_message("Endpoint Destroyed: " + entity_id)

for(var a = 0 ; a < array_length(slaves) ; a++)
{
	instance_destroy(slaves[a])
}
