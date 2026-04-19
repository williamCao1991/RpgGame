if (file_exists("save_data.json"))
{
    file_delete("save_data.json");
}

// Reset all save-related globals
global.load_x = undefined;
global.load_y = undefined;
global.is_loading_game = false;
global.has_saved = false;
global.achievements_unlocked = [false, false, false, false, false];
global.boss_unlock = 0;
global.start_new_game = true;
global.skip_loading = true;

// Hide popup and unlock background UI
layer_set_visible("popup_SaveCheck", false);
global.ui_block = false;

if (!instance_exists(obj_controller)) {
    instance_create_depth(0, 0, 0, obj_controller);
}

// Go to first stage
room_goto(rm_stage_1);

layer_set_visible("TutorialLayer", true);