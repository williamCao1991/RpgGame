if (room == rm_achievements_page || room == rm_menu || room == rm_combat_1 || room == rm_combat_4) {
    visible = false;
    global.player_input_disabled = true;
    exit;
}

visible = true;
global.player_input_disabled = false;

// Show tutorial on fresh new game entry to stage 1
if (room == rm_stage_1 && global.start_new_game) {
    layer_set_visible("TutorialLayer", true);
    global.start_new_game = false;
}

// Apply loaded stats when returning from scr_load_game()
if (global.is_loading_game) {
    if (!is_undefined(global.load_x) && !is_undefined(global.load_y)) {
        x = global.load_x;
        y = global.load_y;
    }
    if (variable_global_exists("load_hp"))        hp        = global.load_hp;
    if (variable_global_exists("load_hp_total"))  hp_total  = global.load_hp_total;
    if (variable_global_exists("load_eng"))       eng       = global.load_eng;
    if (variable_global_exists("load_eng_total")) eng_total = global.load_eng_total;
    global.load_x          = undefined;
    global.load_y          = undefined;
    global.is_loading_game = false;
}

// Spawn from door
if (global.spawn_from_door) {
    x = global.spawn_x;
    y = global.spawn_y;
    global.spawn_from_door = false;
    scr_save_game();
}

// Save when returning from combat
if (global.pending_save_on_return) {
    global.pending_save_on_return = false;
    scr_save_game();
}

// Set player scale per room
switch (room) {
	case rm_stage_4:
		image_xscale = 0.1005917;
		image_yscale = 0.1085044;
		break;
	case rm_stage_3:
		image_xscale = 0.04675255;
		image_yscale = 0.04985337;
		break;
	default:
		image_xscale = 0.05325444;
		image_yscale = 0.06158356;
		break;
}