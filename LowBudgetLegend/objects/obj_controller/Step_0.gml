// Check if the current room is one where pausing is allowed
var can_pause = (room == rm_combat_1 || room == rm_stage_1 || room == rm_stage_2 || room == rm_stage_3);

// Variables to track if certain UI layers are currently open
var in_settings = false;
var in_control = false;

// Check if the settings layer exists, then see if it is visible (open)
if (layer_exists("SettingLayer"))
{
    in_settings = layer_get_visible("SettingLayer");
}

// Check if the control layer exists, then see if it is visible (open)
if (layer_exists("ControlLayer"))
{
    in_control = layer_get_visible("ControlLayer");
}

// Only allow the pause menu to open if:
// - we are in a valid gameplay room
// - the settings menu is NOT open
// - the control menu is NOT open
if (can_pause && !in_settings && !in_control)
{
    // Check if the ESC key was just pressed
    if (keyboard_check_pressed(vk_escape))
    {
        // Show the pause menu layer
        layer_set_visible("PauseLayer2", true);
    }
}

// Get mouse wheel movement (down = positive, up = negative)
var _wheel = mouse_wheel_down() - mouse_wheel_up();

// If the mouse wheel was moved
if (_wheel != 0) {
	// Adjust dragData so the scrollable list moves up or down
	dragData -= _wheel * 15;
}
	
// Check if the save message timer is still active
if (global.saveMessageTimer > 0)
{ 
	// Decrease the timer each frame
	global.saveMessageTimer--; 
	
	// If the timer has finished
	if (global.saveMessageTimer <= 0) 
	{ 
		// Remove the save message from the screen
		global.saveMessage = "";
	} 
}