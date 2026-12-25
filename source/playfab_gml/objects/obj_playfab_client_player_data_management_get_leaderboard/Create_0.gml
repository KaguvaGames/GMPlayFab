
event_inherited();

text = "Get Leaderboard"

dialog_text = "StatisticName"
dialog_text_default = "Statistic_Max"

dialog_func = function(str)
	{
		var _required = new PlayFabClientPlayerDataManagementGetLeaderboardArgsRequired()
			_required.StartPosition = 0
			_required.StatisticName = str
			playfab_client_player_data_management_get_leaderboard(_required, {},
					function(data)
					{
						instance_create_depth(room_width/2,room_height/2,0,Obj_Leaderboard_Demo,{leaderboard_data: data.data.Leaderboard})
						demo_show(data)
						show_debug_message(data)
					},
					function(err)
					{
						demo_show(err)
						show_debug_message(err)
					})
	}

