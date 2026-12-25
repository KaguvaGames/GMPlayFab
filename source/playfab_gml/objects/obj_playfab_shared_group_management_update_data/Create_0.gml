
event_inherited();

text = "Update Data"

dialog_text = "GroupId,key1,value1,key2,value2...keyN,valueN"
dialog_text_default = "MySharedGroup01,Key1,Value1,Key2,Value2"

dialog_func = function(msg)
{
	var _array = string_split(msg,",")
	var groupId = _array[0]
	var K_V = []
	array_copy(K_V,0,_array,1,array_length(_array)-1)
	
	
	var _struct = {}
	for(var i = 0 ; i < array_length(K_V) ; i+=2)
		struct_set(_struct,K_V[i],K_V[i+1])
	
	var _requiered = new PlayFabClientSharedGroupDataUpdateDataArgsRequired()
	_requiered.SharedGroupId = groupId
	var _optional = new PlayFabClientSharedGroupDataUpdateDataArgsOptional()
	_optional.Permission = "Private"/*"Public"*/
	_optional.Data = _struct
	playfab_client_shared_group_data_update_data(_requiered,_optional,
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
