

if(async_load[?"id"] == request)
if (async_load[?"status"])
if (async_load[?"result"] != "")
{
	var str = async_load[?"result"];
	dialog_func(str)
}
