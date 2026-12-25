/// Demo only: the guide line at the top of each screen and the panel with the last answer (see scr_demo).
if (instance_number(obj_demo_overlay) > 1) {
	instance_destroy();
	exit;
}
result_title = "";
result_ok = true;
result_lines = [];
result_scroll = 0;
result_time = 0;
panel_h = 180;	// the top of every demo screen is free for it
