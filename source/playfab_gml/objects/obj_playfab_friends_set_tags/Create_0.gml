
event_inherited();

text = "Set Tags"

dialog_text = "PlayFabId,tag1,tag2,tag3,...tagN"
dialog_text_default = ""

dialog_func = function(str)
{
	var array = string_split(str,",")
	var playfabid = array[0]
	var tags = []
	array_copy(tags,0,array,1,array_length(array)-1)
	
	playfab_client_friends_set_tags(playfabid, playfabid, tags,
		function(data)
		{
			show_debug_message(data)
			demo_show(data)
		},
		function(error)
		{
			demo_show(error)
		})
}
