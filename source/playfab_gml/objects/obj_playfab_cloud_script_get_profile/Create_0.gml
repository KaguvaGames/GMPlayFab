
event_inherited();

text = "GetProfile"

dialog_text = "PlayFabId:"
dialog_text_default = ""

dialog_func = function(str)
		{
			var _required = new PlayFabClientExecuteCloudScriptArgsRequired()
				_required.FunctionName = "GetProfile"
				var _optional = {FunctionParameter: {EntityID: {Id: "5FB633EC3F419CBB",Type:"title_player_account"}}}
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

