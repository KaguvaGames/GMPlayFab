
//serializedNetworkDescriptor
//connectionString
//invitingEntity

PlayerProfile = {}
request = noone

var _serializedNetworkDescriptor = ""
if(variable_instance_exists(id,"serializedNetworkDescriptor"))
	_serializedNetworkDescriptor = serializedNetworkDescriptor
else
	serializedNetworkDescriptor = ""

var _connectionString = ""
if(variable_instance_exists(id,"connectionString"))
	_connectionString = connectionString
else
	connectionString = ""

var _invitingEntity = {Id:"",Type:""}
if(variable_instance_exists(id,"invitingEntity"))
	_invitingEntity = invitingEntity
else
	invitingEntity = {Id:"",Type:""}


show_debug_message($"[INVITATION] Invitation Created {id}")
show_debug_message([serializedNetworkDescriptor,connectionString,invitingEntity])

var me = id
with(object_index)
if(me != id)
{


show_debug_message([serializedNetworkDescriptor,_serializedNetworkDescriptor])
show_debug_message([connectionString,_connectionString])
show_debug_message([invitingEntity.Type,_invitingEntity.Type])
show_debug_message([invitingEntity.Id,_invitingEntity.Id])

if(serializedNetworkDescriptor == _serializedNetworkDescriptor)
if(connectionString == _connectionString)
if(invitingEntity.Type == _invitingEntity.Type)
if(invitingEntity.Id == _invitingEntity.Id)
	{
		show_debug_message($"[INVITATION] Duplicated invtation {id}")
		instance_destroy(me)
		exit
	}
}


alarm[0] = 1

