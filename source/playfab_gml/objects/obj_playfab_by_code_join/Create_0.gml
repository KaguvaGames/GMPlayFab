
event_inherited();

text = "Join"

dialog_text = "code"
dialog_text_default = ""

dialog_func = function(str){
	
		var _required = new PlayFabClientExecuteCloudScriptArgsRequired()
		_required.FunctionName = "CodeRead"
		var _optional = {FunctionParameter: {code: str}}
		playfab_client_execute_cloud_script(_required, _optional,
				function(data)
				{
					playfab_party_connect_to_network(data.data.FunctionResult)
				},
				function(err)
				{
					demo_show(err)
					show_debug_message(err)			
				}
			)
	}