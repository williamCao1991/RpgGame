if (layer_get_visible("popup_SaveCheck")) exit;
if (!enabled) exit;

// Save player position so back button restores them to the right spot
if (instance_exists(Obj_Player)) {
    global.return_x = Obj_Player.x;
    global.return_y = Obj_Player.y;
}

// Store the actual current room so the back button returns here correctly
// Was hardcoded to rm_menu which caused state wipes on return
global.previous_room = room;

room_goto(rm_achievements_page);