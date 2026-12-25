
event_inherited();

text = "Write Title Event"

dialog_text = "Event"
dialog_text_default = ""

dialog_func = function(str)
	{
		var _required = new PlayFabClientAnalyticsWriteTitleEventArgsRequired()
			_required.EventName = str
			playfab_client_analytics_write_title_event(_required,
					function(data)
					{
						demo_show(data)
						show_debug_message(data)
					},
					function(err)
					{
						demo_show(err)
						show_debug_message(err)
					})
	}

