
depth = -10

image_xscale = 5
image_yscale = 7

children_list = []
alarm[0] = room_speed*5

show_debug_message("---------------")
var _array = leaderboard_data
for(var a = 0 ; a < array_length(_array) ; a++)
{
	var score_data = _array[a]
	show_debug_message($"{score_data.Position} - {score_data.PlayFabId} - {score_data.StatValue}")
	
	var ins = instance_create_depth(bbox_left+30,bbox_top+75+a*40,depth-1,Obj_Leaderboard_Demo_Score,score_data)
	array_push(children_list,ins)
}
show_debug_message("---------------")

