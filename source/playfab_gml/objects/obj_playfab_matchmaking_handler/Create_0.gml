
network_server_exposed_code = create_code()//edited on each matchmaking system

playfab_party_set_callback_create_new_network(function(data)
	{
		if(!data.success)
		{
			//demo_show("CREATE ERROR: " + playfab_party_error_codes(async_load[?"error"]))
			show_debug_message("CREATE ERROR: " + playfab_party_error_codes(data.error))
			exit
		}
		
		var descriptor = data.serialized_network_descriptor
		
		var _required = new PlayFabClientExecuteCloudScriptArgsRequired()
				_required.FunctionName = "CodeCreate"
				var _optional = {FunctionParameter: {code: network_server_exposed_code, data: descriptor}}
				playfab_client_execute_cloud_script(_required, _optional,
				function(data)
				{
					var code = string(data.data.FunctionResult)
					if(string_length(code) < 5)
						demo_show("Code: " + code)
				},
				function(err)
				{demo_show(err)}
			)
		
		//demo_show($"CREATE SUCCESS\nNetwork description copied:\n{descriptor}")
		
		//join
		playfab_party_connect_to_network(descriptor)
	})


playfab_party_set_callback_connect_to_network_completed(function(data){
		if(!data.success)
		{
			demo_show("JOIN ERROR: " + playfab_party_error_codes(data.error))
			exit
		}
		
		playfab_party_network_authenticate_local_user("TEST_NETWORK_ID")
		playfab_party_network_connect_chat_control()
		playfab_party_network_create_endpoint()
		
		room_goto(rm_playfab_party_game)
	})


