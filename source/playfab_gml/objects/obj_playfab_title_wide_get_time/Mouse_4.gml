

playfab_client_title_wide_data_management_get_time(
			function(data)
			{
				demo_show(data)
				show_debug_message(data)
			},
			function(err)
			{
				demo_show(err)
				show_debug_message(err)
			}
		)

