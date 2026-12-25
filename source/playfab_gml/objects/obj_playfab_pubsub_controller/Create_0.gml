
if(os_type == os_macosx)
{
	demo_show("[MACOS/PlayFab] Deleted obj_playfab_pubsub_controller To Avoid A Crash...")
	instance_destroy()
	exit
}

connected = false
invitation_topic = ""

reconnect_struct = {}

var entityKey = playfab_get_login_data_entity_token().Entity
//var pubSubConnectionHandle = playfab_pubsub_get_connection_handle(obj_playfab_pubsub_controller.pubsub_ins)
var resourceId = "@me"
var subscriptionVersion = 1
var type = "LobbyInvite"
struct_set(reconnect_struct,"invitations",
	{
		entityKey: entityKey,
		//pubSubConnectionHandle: pubSubConnectionHandle,
		resourceId: resourceId,
		subscriptionVersion: subscriptionVersion,
		type: type
	})

function active_buttons()
{
	with(obj_gm_button_goto)
	if(goto == rm_playfab_matchmaking_lobbies or goto == rm_playfab_matchmaking)
		locked = false
}

invitation_arrived = function(data)
{
	show_debug_message("Invitation Arrived!")
	show_debug_message(data)
	
	if(struct_exists(data,"arguments"))
	if(is_array(data.arguments))
	for(var a = 0 ; a < array_length(data.arguments) ; a++)
	if(struct_exists(data.arguments[a],"payload"))
	{
		var payload = json_parse(base64_decode(data.arguments[a].payload))
		
		//{"invitingEntity":{"Type":"title_player_account","Id":"E9C0756DE6B6963B"},"connectionString":"cv2:15e74a5f-054c-41fa-8aa7-0d3739a5e1bb.r-20230509|154467|kv1:sj05wrz6Zef/Mth3KX/JnWUmJcdQ8Jv8TLj4+i70kOs="}
		var invitingEntity = payload.invitingEntity
		var connectionString = payload.connectionString
		
		instance_create_depth(0,0,0,obj_playfab_invitation,{connectionString: connectionString, invitingEntity: invitingEntity})
	}
}

callback_failed = function()
{
	//This is onle called in first try connection
	connected = false
	
	//Should be called on callback_destroyed()
	//pubsub_ins = playfab_pubsub_create(callback_success,callback_failed)
}

callback_success = function(_struct)
{
	connected = true
	
	var names = struct_get_names(reconnect_struct)
	for(var a = 0 ; a < array_length(names) ; a++)
	{
		var key = names[a]
		var struct = struct_get(reconnect_struct,key)
		
		var entityKey = struct.entityKey
		var pubSubConnectionHandle = playfab_pubsub_get_connection_handle(obj_playfab_pubsub_controller.pubsub_ins)
		var resourceId = struct.resourceId
		var subscriptionVersion = struct.subscriptionVersion
		var type = struct.type
		
		playfab_multiplayer_lobby_subscribe_to_lobby_resource({EntityKey: entityKey, PubSubConnectionHandle: pubSubConnectionHandle, ResourceId: resourceId, SubscriptionVersion: subscriptionVersion, Type: type},{},
			function(data)
			{
				//demo_show("Subscribe SUCCESS: " + json_stringify(data))
				show_debug_message("Subscribe SUCCESS: " + json_stringify(data))
			
				invitation_topic = data.data.Topic
				struct_set(obj_playfab_pubsub_controller.pubsub_ins.update_callbacks,invitation_topic,invitation_arrived)
			},
			function(err)
			{
				//demo_show("FAILED subscribe")
				show_debug_message("FAILED subscribe")
				show_debug_message(err)
			})
	
		active_buttons()
	}
}

callback_destroyed = function()
{
	connected = false
	
	//We are NOT connected now, so let's go back if we are in the lobby room... (lobbies need a pubsub connection)
	if(instance_number(obj_playfab_lobbies_lobbie))//if(room == rm_playfab_matchmaking_lobbie)
	{
		//if get disconected here it's crital and need enter again
		room_goto(rm_playfab_menu)
	}
	
	//Reconnect!
	show_debug_message("PubSub Try Reconnect!")
	if(playfab_is_logged_in())
		pubsub_ins = playfab_pubsub_create(callback_success,callback_failed,callback_destroyed)	
	else
		alarm[0] = room_speed
}

pubsub_ins = playfab_pubsub_create(callback_success,callback_failed,callback_destroyed)


