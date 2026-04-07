switch (button_id) 
{ 
	case 6: // Continue game
    // Turn off pause state so player can move again
    global.paused = false;
    
    // Hide the pause menu UI layer
    layer_set_visible("PauseLayer2", false);
    break;
	
	
	
	
	case 7: // Save Game 
	// Call the save function to store game data
	scr_save_game(); 
	break; 
	
	
	
	
	case 8: // Exit game

    // Hide pause menu
    if (layer_exists("PauseLayer2"))
    {
        layer_set_visible("PauseLayer2", false);
    }

    // Return to main menu
    room_goto(rm_menu);

    break;

	
	
	case 9: // Achievement page 
	// Save the current room so we can return to it later
	global.previous_room = room;
	
	// Switch to the achievements room
	room_goto(rm_achievements_page);
	
	// Hide the pause menu UI
	layer_set_visible("PauseLayer2", false);
	break;
	
	
	
	
	case 10: // Setting page 
	// Check if the settings layer exists before using it
	if (layer_exists("SettingLayer"))
    {
        // Show the settings menu UI
        layer_set_visible("SettingLayer", true);
    }

    // Check if the pause layer exists
    if (layer_exists("PauseLayer2"))
    {
        // Hide the pause menu when opening settings
        layer_set_visible("PauseLayer2", false);
    }
    break;
}