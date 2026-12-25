/// Who is logged in. Tokens are secrets: only their first characters are shown.
draw_set_valign(fa_top)
draw_set_halign(fa_left)
draw_set_font(fnt_gm_15)
var _et = playfab_get_login_data_entity_token()
if (!playfab_is_logged_in() || !is_struct(_et)) {
	draw_text(x, y, "Not logged in")
	exit
}
draw_text(x,y,"Playfab Id: " + playfab_get_playfab_id())
draw_text(x,y+20,$"Entity Token: {string_copy(_et.EntityToken, 1, 8)}...")
draw_text(x,y+40,$"Entity Type: {_et.Entity.Type}")
draw_text(x,y+60,$"Entity Id: {_et.Entity.Id}")
