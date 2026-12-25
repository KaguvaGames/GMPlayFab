
first_lobbie_get = true

lobby_struct = {}
function lobbie_get_action()
	{
		playfab_multiplayer_lobby_get_lobby(LobbyId,{},
			function(_struct)
			{
				//{ status : "OK", code : 200, data : { Lobby : { ChangeNumber : 1, MaxPlayers : 32, Owner : { Type : "title_player_account", Id : "5FB633EC3F419CBB", TypeString : "title_player_account" }, OwnerMigrationPolicy : "None", UseConnections : 1, AccessPolicy : "Public", MembershipLock : "Unlocked", Members : [ { MemberEntity : { Type : "title_player_account", Id : "5FB633EC3F419CBB", TypeString : "title_player_account" }, MemberData : { name : "Kaguva" }, PubSubConnectionHandle : "1.Y2VudHJhbC11c35wdWJzdWItc2lnbmFsci1wcm9kLXdlc3R1czMtMDAyfkM4RE1uSHY0bFJ0cHRhd1NzdDVEbUE0dkRFWFE2MDI=" } ], LobbyId : "f0142410-5afd-4f4f-850b-00d464bcc3aa.r-20230509", ConnectionString : "cv2:f0142410-5afd-4f4f-850b-00d464bcc3aa.r-20230509|154467|kv1:z+qeC3FqDviS5ZhK1okSbzmPQ3uYi3LDkI/Svciwnfs=" } } }
				//show_debug_message("Get Lobbie: " + json_stringify(_struct))
				lobby_struct = _struct
			
				//Looking for inactive users..... 
				//and give them an oportunity... 
				//if not kick out :)
				var at_leat_one_inactive = false
				for(var i = 0 ; i < array_length(lobby_struct.data.Lobby.Members) ; i++)
				if("" == lobby_struct.data.Lobby.Members[i].PubSubConnectionHandle)
					at_leat_one_inactive = true
			
				//TODO: This should be better, in unfortunate case case can be triggered early....
				if(at_leat_one_inactive)
					if(alarm[0] == -1)
					alarm[0] = room_speed*5
				else
					at_leat_one_inactive = -1
					
					
				if(first_lobbie_get)
				{
					first_lobbie_get = false
					
					if(struct_exists(_struct.data.Lobby,"Owner"))
					if(_struct.data.Lobby.Owner.Id == playfab_party_local_user_get_entity_id())
					{
						obj_playfab_matchmaking_handler.network_server_exposed_code = _struct.data.Lobby.ConnectionString
						playfab_party_create_new_network(
								{
									identifier:"TEST_NETWORK_ID",
									revocability: PartyInvitationRevocability.ANYONE,
									entityIds:[]
								},
								{
									maxDeviceCount: PARTY_MAX_NETWORK_CONFIGURATION_MAX_DEVICE_COUNT,
									maxDevicesPerUserCount: 1,
									maxEndpointsPerDeviceCount: 1,
									maxUserCount: PARTY_MAX_NETWORK_CONFIGURATION_MAX_DEVICE_COUNT,
									maxUsersPerDeviceCount: 1,
									//directPeerConnectivityOptions: PartyDirectPeerConnectivityOptions.NONE
									directPeerConnectivityOptions: PartyDirectPeerConnectivityOptions.ANY_PLATFORM_TYPE|PartyDirectPeerConnectivityOptions.ANY_ENTITY_LOGIN_PROVIDER,
								}
							)
						return
					}
					//else
					//{
						alarm[1] = room_speed
					//}
				}
			},
			function(err)
			{
				show_debug_message("Get Lobbie ERROR")
			}
		)
	}
	
lobbie_get = function(data)//Should be variable!
	{
		
		if(data.arguments[0].topic != topic)
			{return}
		
		show_debug_message("Lobby update!")
			
		lobbie_get_action()
	}

//necesary for unsubcribe
entityKey = playfab_get_login_data_entity_token().Entity
pubSubConnectionHandle = playfab_pubsub_get_connection_handle(obj_playfab_pubsub_controller.pubsub_ins)
resourceId = LobbyId
subscriptionVersion = 1
type = "LobbyChange"

topic = ""
playfab_multiplayer_lobby_subscribe_to_lobby_resource({EntityKey: entityKey, PubSubConnectionHandle: pubSubConnectionHandle, ResourceId: resourceId, SubscriptionVersion: subscriptionVersion, Type: type},{},
	function(data)
	{
		demo_show("SUCCESS subscribe: " + json_stringify(data))
		show_debug_message("SUCCESS subscribe: " + json_stringify(data))
		
		topic = data.data.Topic
		struct_set(obj_playfab_pubsub_controller.pubsub_ins.update_callbacks,topic,lobbie_get)
		
		lobbie_get_action();
	},
	function(err)
	{
		//demo_show("FAILED subscribe")
		show_debug_message("FAILED subscribe")
		show_debug_message(err)
	})
