if (layer_get_visible("popup_SaveCheck")) exit;

// If a save file exists → show popup instead of starting immediately
if (file_exists("save_data.json"))
{
    // Show your confirmation popup
    if (layer_exists("popup_SaveCheck"))
    {
		global.ui_block = true;
        layer_set_visible("popup_SaveCheck", true);
    }

    // Stop here so game does NOT start yet
    exit;
}


if (file_exists("save_data.json"))
{
    file_delete("save_data.json");
	layer_set_visible("Popup_SaveCheck",true);
}


// Reset all save-related globals
global.load_x = 0;
global.load_y = 0;
global.is_loading_game = false;
global.has_saved = false;
global.achievements_unlocked = [false, false, false, false, false];
global.boss_unlock = 0;
global.start_new_game = true;


// Make sure no load script runs automatically
global.skip_loading = true;

if (!instance_exists(obj_controller)) {
    instance_create_depth(0, 0, 0, obj_controller);
}

room_goto(rm_stage_1);