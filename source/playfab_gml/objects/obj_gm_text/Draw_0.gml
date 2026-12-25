
// Apply basic text properties
draw_set_font(font)
draw_set_color(color)
draw_set_halign(halign)
draw_set_valign(valign)

// Draw base sprite (background)
if(sprite_exists(sprite_index)) {
	draw_self();
	// a label wider than its button is drawn smaller, so it stays inside
	var _room = sprite_width - 12;
	var _tw = string_width(text);
	if (_tw > _room && _tw > 0) {
		var _s = _room / _tw;
		draw_text_transformed(x, y, text, _s, _s, 0);
		exit;
	}
}

// Draw the text (forground)
draw_text(x, y, text)
