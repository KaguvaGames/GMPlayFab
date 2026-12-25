
show_debug_message("GameCenter Pressed")

if(GameCenter_LocalPlayer_IsAuthenticated())
	event_user(0)
else
	GameCenter_LocalPlayer_Authenticate()
