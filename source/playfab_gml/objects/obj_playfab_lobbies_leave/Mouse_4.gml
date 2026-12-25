

with(obj_playfab_lobbies_lobbie)
{
	struct_remove(obj_playfab_pubsub_controller.pubsub_ins.update_callbacks,topic)
	playfab_multiplayer_lobby_unsubscribe_from_lobby_resource({EntityKey: entityKey, PubSubConnectionHandle: pubSubConnectionHandle, ResourceId: resourceId, SubscriptionVersion: subscriptionVersion, Type: type},
			{},
			function()
			{
				show_debug_message("lobby_Unsubscribe SUCCESS")
			},
			function()
			{
				show_debug_message("lobby_Unsubscribe FAILED")
			}
		)

	playfab_multiplayer_lobby_leave_lobby(
			{MemberEntity:entityKey,LobbyId:resourceId},
			function()
			{
				show_debug_message("Lobbie Leave SUCCESS")
			},
			function()
			{
				show_debug_message("Lobbie Leave FAILED")
			}
		)
}
room_goto(rm_playfab_menu)
