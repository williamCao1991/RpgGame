if (room == rm_achievements_page) exit;

// Restore position after visiting achievements page
if (variable_global_exists("pre_achievements_x") && !is_undefined(global.pre_achievements_x)) {
    x = global.pre_achievements_x;
    y = global.pre_achievements_y;
    global.pre_achievements_x = undefined;
    global.pre_achievements_y = undefined;
}

if (global.spawn_from_door) {
    x = global.spawn_x;
    y = global.spawn_y;
}

if (global.pending_save_on_return) {
    global.pending_save_on_return = false;
    scr_save_game();
}