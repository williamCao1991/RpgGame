// Check if the current room is one where pausing is allowed
var can_pause = (room == rm_combat_1 || room == rm_stage_1 || room == rm_stage_2 || room == rm_stage_3|| room == rm_stage_4);

// Check layers safely — only call layer_get_visible if the layer exists
var in_settings = layer_exists("SettingLayer") && layer_get_visible("SettingLayer");
var in_control  = layer_exists("ControlLayer") && layer_get_visible("ControlLayer");

// Only allow the pause menu to open if:
// - we are in a valid gameplay room
// - the settings menu is NOT open
// - the control menu is NOT open
if (can_pause && !in_settings && !in_control) {
    if (keyboard_check_pressed(vk_escape)) {
        layer_set_visible("PauseLayer2", true);
    }
}

// Get mouse wheel movement (down = positive, up = negative)
var _wheel = mouse_wheel_down() - mouse_wheel_up();
if (_wheel != 0) {
    dragData -= _wheel * 15;
}

// Save message timer countdown
if (global.saveMessageTimer > 0) {
    global.saveMessageTimer--;
    if (global.saveMessageTimer <= 0) {
        global.saveMessage = "";
    }
}