
event_inherited();

text = "Cancel"
				
function ticket_cancel()
{
	with(obj_playfab_matchmaking_create)
	if(locked)
		playfab_multiplayer_matchmaking_cancel_matchmaking_ticket({QueueName: queue_name, TicketId: ticket_id}, {}, noone, noone)
}
