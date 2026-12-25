
function create_code(digits = 4,characters = "0123456789")
{
	characters = string_replace(characters,"0","")//0 make issues.... just dont use it
	
	var str = ""
	repeat(digits)
		str += string_char_at(characters,irandom(string_length(characters)))
	
	return str
}

function playfab_version_to_num(_version)
{
	var num = 0
	var array = string_split(_version,".")
	var len = array_length(array);
	for(var a = 0 ; a < len ; a++)
		num += real(array[a])*power(1000,len-1-a)
		
	return num
}

	/// @func playfab_uuid_v4()
	/// @desc Generate a UUID v4 string: xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx
function playfab_uuid_v4()
{
	var hex = "0123456789abcdef";

	// 32 hex chars
	var s = "";
	for (var i = 0; i < 32; i++)
	{
		var n = irandom(15); // 0..15
		s += string_char_at(hex, n + 1);
	}

	// Set version nibble (UUID v4): s[12] = '4' (0-based index)
	// string positions in GML are 1-based, so position = 13
	s = string_delete(s, 13, 1);
	s = string_insert("4", s, 13);

	// Set variant nibble: s[16] must be 8..b (0-based), so position = 17
	var vn = irandom_range(8, 11); // 8,9,a,b
	s = string_delete(s, 17, 1);
	s = string_insert(string_char_at(hex, vn + 1), s, 17);

	// Insert hyphens: 8-4-4-4-12
	return
		string_copy(s,  1,  8) + "-" +
		string_copy(s,  9,  4) + "-" +
		string_copy(s, 13,  4) + "-" +
		string_copy(s, 17,  4) + "-" +
		string_copy(s, 21, 12);
}
	

/// A PlayFab login's reply (client or server, any of obj_gns_login's ways) for the log WITHOUT its secrets: the
/// SessionTicket and the EntityToken work for 24 h for whoever has them, and the web builds print DEBUG to the
/// browser's console. Only who logged in, whether new, and until when
function playfab_login_summary(_data)
{
	var _d = (is_struct(_data) and struct_exists(_data, "data") and is_struct(_data.data))? _data.data : {}
	var _tok = (struct_exists(_d, "EntityToken") and is_struct(_d.EntityToken))? _d.EntityToken : _d
	var _ent = (struct_exists(_tok, "Entity") and is_struct(_tok.Entity))? _tok.Entity : {}
	return $"[Login] code {_data[$ "code"] ?? "?"}, PlayFabId {_d[$ "PlayFabId"] ?? "-"}, new {_d[$ "NewlyCreated"] ?? "-"}, entity {_ent[$ "Type"] ?? "-"} {_ent[$ "Id"] ?? "-"}, token until {_tok[$ "TokenExpiration"] ?? "-"}";
}
