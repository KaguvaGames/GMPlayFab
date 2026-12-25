/// GMPlayFab core: pending requests and the stored login (scripts/playfab_core). Made on first use; persistent.
if (instance_number(obj_playfab_core) > 1) {
	instance_destroy();
	exit;
}
requests = {};
login_data = {};
login = false;
later = [];	// failures found before sending, delivered next frame (Begin Step)
frame = 0;
