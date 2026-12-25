
switch(async_load[?"type"])
{
	case "MobilUtils_iOS_Mic_Request":
		
		demo_show(json_encode(async_load))
		
		var granted = async_load[?"granted"]
		
		room_goto(rm_playfab_menu)
		
	break
}