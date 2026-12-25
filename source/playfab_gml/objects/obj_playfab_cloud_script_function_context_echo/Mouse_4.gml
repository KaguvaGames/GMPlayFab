
var _required = new PlayFabClientExecuteCloudScriptArgsRequired()
_required.FunctionName = "FunctionContextEcho"
var _optional = {FunctionParameter:{arg0:"v1",arg2:123,arg3:[1,2,3],arg3:{k1:"1",k2:"2"}}}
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
