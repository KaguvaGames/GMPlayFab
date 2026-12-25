
event_inherited();

text = "PushNotification"

dialog_text = "PlayFabId:"
dialog_text_default = ""

dialog_func = function(str)
		{
			var _required = new PlayFabClientExecuteCloudScriptArgsRequired()
				_required.FunctionName = "PushNotification"
				var _optional = {FunctionParameter: {PlayFabId: str}}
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

