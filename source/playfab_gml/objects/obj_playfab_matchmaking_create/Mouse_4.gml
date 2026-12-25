
if(locked)
	exit

locked = true

playfab_multiplayer_matchmaking_create_matchmaking_ticket(
		{
			Creator: playfab_get_login_data_entity_token().Entity,
			GiveUpAfterSeconds: 60,
			QueueName: queue_name
		},
		{
			MemberAttributes: {DataObject:{}/*,EscapedDataObject:""*/}
		},
		function(data)
		{
			//demo_show("SUCCESS CREATE TICKET: " + json_stringify(data))
			//show_debug_message("SUCCESS CREATE TICKET: " + json_stringify(data))
		
			ticket_id = data.data.TicketId
		
			alarm[0] = 1
		}, function(err)
			{
				locked = false
				
				demo_show("FAILED CREATE TICKET")
				show_debug_message("FAILED CREATE TICKET")
				show_debug_message(err)
			})
