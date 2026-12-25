
var _required = new PlayFabClientExecuteCloudScriptArgsRequired()
_required.FunctionName = "CodesClean"
playfab_client_execute_cloud_script(_required, {},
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
