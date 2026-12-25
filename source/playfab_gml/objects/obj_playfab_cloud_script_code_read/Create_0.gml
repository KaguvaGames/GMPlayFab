
event_inherited();

text = "CodeRead"


dialog_text = "Code:"
dialog_text_default = ""

dialog_func = function(str)
{
	var _required = new PlayFabClientExecuteCloudScriptArgsRequired()
		_required.FunctionName = "CodeRead"
		var _optional = {FunctionParameter: {code: str}}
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
}