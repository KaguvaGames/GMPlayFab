
draw_set_font(fnt_gm_20)
draw_set_valign(fa_center)
draw_set_halign(fa_left)
draw_text(x+40,y,$"{Position}: {StatValue} -> {DisplayName} ")

if(sprite_exists(spr))
	draw_sprite_stretched(spr,0,x-15,y-15,30,30)
