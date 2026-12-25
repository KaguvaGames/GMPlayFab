/// Drive the steps: wait for the step to finish, let it settle (late or second callbacks), check, go on.
if (!step_done) {
	var _limit = steps[step_i][$ "limit"] ?? 30;
	if (current_time - step_t0 > _limit * 1000) {
		fail(steps[step_i].name, $"timed out: no callback in {_limit} s");
		step_done = true;
		settle = 1;
	}
	exit;
}
if (settle > 0) {
	if (shot_name != "" && settle == 2) {// the demo-room screenshot, near the end of the room's wait
		// the game picture plus the demo's GUI overlay (application_surface holds no Draw GUI)
		if (surface_exists(application_surface)) {
			var _w = surface_get_width(application_surface), _h = surface_get_height(application_surface);
			var _s = surface_create(_w, _h);
			surface_set_target(_s);
			draw_clear(c_black);
			draw_surface(application_surface, 0, 0);
			with (obj_demo_overlay) event_perform(ev_draw, ev_gui);
			surface_reset_target();
			surface_save(_s, "playfab_autotest_" + shot_name + ".png");
			surface_free(_s);
		}
		else
			screen_save("playfab_autotest_" + shot_name + ".png");
		if (shot_name != "rm_playfab_menu")
			check(instance_exists(obj_demo_overlay) && demo_guide_text(shot_name) != "", "demo guide on " + shot_name);
		log("shot playfab_autotest_" + shot_name + ".png");
		shot_name = "";
	}
	settle--;
	exit;
}
if (step_i >= 0) {
	// every callback made in the step ran exactly once (the one in memo.expect_zero: never)
	var _names = struct_get_names(counters);
	for (var i = 0; i < array_length(_names); i++) {
		var _want = (_names[i] == (memo[$ "expect_zero"] ?? "")) ? 0 : 1;
		if (counters[$ _names[i]] != _want)
			fail(_names[i] + " call count", $"called {counters[$ _names[i]]} times, expected {_want}");
	}
	counters = {};
	memo.expect_zero = "";
}
step_i++;
if (step_i >= array_length(steps)) {
	log($"AUTOTEST RESULT: {passes} pass, {fails} fail, {skips} skip");
	var _f = file_text_open_write("playfab_autotest_log.txt");
	for (var i = 0; i < array_length(lines); i++) {
		file_text_write_string(_f, lines[i]);
		file_text_writeln(_f);
	}
	file_text_close(_f);
	game_end();
	instance_destroy();
	exit;
}
step_done = false;
step_t0 = current_time;
log("-- " + steps[step_i].name);
if ((steps[step_i][$ "party"] ?? false) && !party_on) { finish(1); exit; }	// no Party library here
steps[step_i].run();
