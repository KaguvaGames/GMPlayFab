/// Scroll the answer with the wheel or the arrow keys; close it with Escape or a click on the panel.
if (result_title == "")
	exit;
var _rows = max(1, floor((panel_h - 44) / 18));
var _max = max(0, array_length(result_lines) - _rows);
if (mouse_wheel_down() || keyboard_check_pressed(vk_down)) result_scroll = min(result_scroll + 3, _max);
if (mouse_wheel_up() || keyboard_check_pressed(vk_up)) result_scroll = max(result_scroll - 3, 0);
var _my = device_mouse_y_to_gui(0);
if (keyboard_check_pressed(vk_escape) || (mouse_check_button_released(mb_left) && _my < panel_h && current_time - result_time > 300))
	result_title = "";
