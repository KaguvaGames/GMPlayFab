
event_inherited()


/// @description Handle callbacks

// We create a switch on the 'type' of the event being triggered
// The type of events used by the GameCenter API starts with "GameCenter_"
switch(async_load[?"type"])
{
	case "GameCenter_Authenticate":
		if(async_load[?"success"])
		{
			event_user(0)
		}

		break;
}
