/// The top band: the last answer when there is one, else what this screen does.
var _w = display_get_gui_width();
draw_set_halign(fa_left);
draw_set_valign(fa_top);
if (result_title != "") {
	draw_set_alpha(0.94);
	draw_set_colour(make_colour_rgb(24, 24, 28));
	draw_rectangle(0, 0, _w, panel_h, false);
	draw_set_alpha(1);
	draw_set_colour(result_ok ? make_colour_rgb(90, 200, 120) : make_colour_rgb(235, 90, 80));
	draw_rectangle(0, panel_h - 3, _w, panel_h, false);
	draw_set_font(fnt_gm_20);
	draw_text(16, 8, result_title);
	draw_set_font(fnt_gm_15);
	draw_set_colour(c_ltgray);
	draw_set_halign(fa_right);
	draw_text(_w - 16, 12, "wheel / arrows: scroll    click here or Esc: close");
	draw_set_halign(fa_left);
	draw_set_colour(c_white);
	var _rows = max(1, floor((panel_h - 44) / 18));
	var _n = array_length(result_lines);
	for (var i = 0; i < _rows && result_scroll + i < _n; i++) {
		var _line = result_lines[result_scroll + i];
		if (string_length(_line) > 150) _line = string_copy(_line, 1, 147) + "...";
		draw_text(16, 40 + i * 18, _line);
	}
	if (_n > _rows) {
		draw_set_halign(fa_right);
		draw_text(_w - 16, panel_h - 24, $"lines {result_scroll + 1}-{min(_n, result_scroll + _rows)} of {_n}");
		draw_set_halign(fa_left);
	}
	exit;
}
var _guide = demo_guide_text(room_get_name(room));
if (_guide == "" || room == rm_playfab_menu)	// the menu has its own titles there
	exit;
draw_set_font(fnt_gm_15);
draw_set_colour(make_colour_rgb(200, 200, 210));
draw_text_ext(16, 12, _guide, 20, _w - 32);
draw_set_colour(c_white);
