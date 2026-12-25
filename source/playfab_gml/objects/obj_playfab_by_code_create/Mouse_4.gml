

//Limit the number of users with the variable: maxUserCount

obj_playfab_matchmaking_handler.network_server_exposed_code = create_code()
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

//show_debug_message($"playfab_party_create_new_network error: {playfab_party_last_error()}")
