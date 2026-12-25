
event_inherited();

text = "Report Player"

dialog_text = "ReportedId"
dialog_text_default = ""

dialog_func = function(str)
	{
		var _required = new PlayFabClientAccountManagementReportPlayerArgsRequired()
			_required.ReporteeId = str
			playfab_client_account_management_report_player(_required,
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

