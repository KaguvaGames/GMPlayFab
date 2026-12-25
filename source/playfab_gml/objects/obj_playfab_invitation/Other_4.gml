
if(room == rm_playfab_matchmaking_by_invitation)
{
	if(variable_instance_exists(id,"serializedNetworkDescriptor"))
	if(serializedNetworkDescriptor != "")
	{
		show_debug_message($"[INVITATION] Calling connect_to_network() {id}")
		playfab_party_connect_to_network(serializedNetworkDescriptor)
	}
	instance_destroy()
}

