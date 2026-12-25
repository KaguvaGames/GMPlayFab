
var _required = new PlayFabClientExecuteCloudScriptArgsRequired()
_required.FunctionName = "SimpleEcho"
var _optional = {FunctionParameter: "My GML Echo!!!"}
playfab_client_execute_cloud_script(_required, _optional,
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
