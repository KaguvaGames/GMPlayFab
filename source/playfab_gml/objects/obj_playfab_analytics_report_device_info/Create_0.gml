
event_inherited();

text = "Report Device Info"

dialog_text = "Data:"
dialog_text_default = "{key1:\"Value1\",key2:\"Value2\"}"

dialog_func = function(str)
{
	playfab_client_analytics_report_device_info(json_parse(str),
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
