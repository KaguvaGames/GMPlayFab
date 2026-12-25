

playfab_multiplayer_matchmaking_get_matchmaking_ticket({EscapeObject: false, QueueName: queue_name, TicketId: ticket_id}, {},
	function(data)
	{
		//demo_show("SUCCESS Get Ticket: " + json_stringify(data,true))
		//show_debug_message("SUCCESS Get Ticket: " + json_stringify(data))
		
		if(struct_exists(data.data,"CancellationReasonString"))
			var reason = data.data.CancellationReasonString
		
		//show_debug_message("Get Ticket Status: " + data.data.Status)
		text = data.data.Status
		
		switch(data.data.Status)
		{
		 	case "WaitingForPlayers":
			break
			case "WaitingForMatch":
			break
			case "WaitingForServer":
			break
			case "Canceled":
				locked = false
			break
			case "Matched":
				alarm[0] = -1
				playfab_multiplayer_matchmaking_get_match({EscapeObject: false, MatchId: data.data.MatchId, QueueName: queue_name, ReturnMemberAttributes: true}, {},
				function(data)
				{
					//demo_show("SUCCESS Get Match: " + json_stringify(data,true))
					//show_debug_message("SUCCESS Get Match: " + json_stringify(data))
					
					MatchId = data.data.MatchId
					var Members = data.data.Members
					var _members = []
					for(var a = 0 ; a < array_length(Members) ; a++)
						_members[a] = Members[a].Entity.Id
					
					array_sort(_members,true)
					
					if(_members[0] == playfab_party_local_user_get_entity_id())
					{
						obj_playfab_matchmaking_handler.network_server_exposed_code = MatchId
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
									//directPeerConnectivityOptions: PARTY_DIRECT_PEER_CONNECTIVITY_OPTIONS.NONE
									directPeerConnectivityOptions: PartyDirectPeerConnectivityOptions.ANY_PLATFORM_TYPE|PartyDirectPeerConnectivityOptions.ANY_ENTITY_LOGIN_PROVIDER,
								}
							)
					}
					else
					{
						alarm[1] = room_speed
					}
				},
				function(err)
				{
					demo_show("Failed Get Match: " + json_stringify(data,true))
					show_debug_message("Failed Get Match: " + json_stringify(data))
				})
				
			break
		}
	
	}, function(err)
		{
			demo_show("FAILED Get Ticket")
			show_debug_message("FAILED Get Ticket")
			show_debug_message(err)
		})

alarm[0] = room_speed*6
