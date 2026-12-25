
event_inherited();

text = "Remove Members"


dialog_text = "GroupId,Data"
dialog_text_default = $"MySharedGroup01,playfabid1,playfabid2"

dialog_func = function(str)
{
	var _array = string_split(str,",")
	var groupId = _array[0]
	var PlayFabIds_array = []
	array_copy(PlayFabIds_array,0,_array,1,array_length(_array)-1)
	
	playfab_client_shared_group_data_remove_members(groupId, PlayFabIds_array,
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