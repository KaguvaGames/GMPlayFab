
event_inherited();

text = "CodeCreate"

dialog_text = "Code,Data"
dialog_text_default = ""

dialog_func = function(str)
{
	var array = string_split(str,",")
	var code = array[0]
	var data = array[1]

	var _required = new PlayFabClientExecuteCloudScriptArgsRequired()
		_required.FunctionName = "CodeCreate"
		var _optional = {FunctionParameter: {code: code, data: data}}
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