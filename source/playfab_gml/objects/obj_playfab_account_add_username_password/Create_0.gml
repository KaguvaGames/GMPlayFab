
event_inherited();

text = "Add Username Password"

dialog_text = "email,password,username"
dialog_text_default = ""

dialog_func = function(str)
{
	var array = string_split(str,",")
	var email = array[0]
	var password = array[1]
	var username = array[2]
	var _required = new PlayFabClientAccountManagementAddUsernamePasswordArgsRequired()
	_required.Email = email
	_required.Password = password
	_required.Username = username
	playfab_client_account_management_add_username_password(_required,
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