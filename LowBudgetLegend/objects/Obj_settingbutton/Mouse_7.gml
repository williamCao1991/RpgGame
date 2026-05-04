switch (button_id)
{
	case 0: // Back
		with (obj_button_newgame) enabled = true;
		with (obj_button_load) enabled = true;
		with (obj_button_quit_game) enabled = true;
		with (obj_button_achievements) enabled = true;
		layer_set_visible("SettingLayer", false);
		break;
	
	case 1: // controls
		layer_set_visible("ControlLayer", true);
		break;
	
	case 2: // controls back
		layer_set_visible("ControlLayer", false);
		break;
	
	case 3: // easy mode
		break;
	
	case 4: // medium mode
		break;
	
	case 5: // hard mode
		break;
	
	case 6: // Continue game
        if (layer_exists("PauseLayer") && layer_get_visible("PauseLayer")){
            layer_set_visible("PauseLayer", false);
        }
        if (layer_exists("WinLayer") && layer_get_visible("WinLayer")){
            layer_set_visible("WinLayer", false);
        }
		break;
		
	case 7: // Save Game
		scr_save_game();
		break;
	
	case 8: // Exit game
		// Hide the pause layer
        if (layer_exists("PauseLayer") && layer_get_visible("PauseLayer")){
            layer_set_visible("PauseLayer", false);
        }
        //hide the winlayer
        if (layer_exists("WinLayer") && layer_get_visible("WinLayer")){
            layer_set_visible("WinLayer", false);
        }
        //hide the lose layer
        if (layer_exists("LoseLayer") && layer_get_visible("LoseLayer")){
            layer_set_visible("LoseLayer", false);
        }

        // Go to main menu room
        room_goto(rm_menu);
		break;
	
	case 9: // Achievement page
		room_goto(rm_menu);
		break;
	
	case 10: // Setting page
		layer_set_visible("SettingLayer", true);
		break;
	
	case 11: //Tutorial page back button
		layer_set_visible("TutorialLayer", false);
		break;
	
	case 12: //minus volume
		global.game_volume -= 0.05;
		break;
	
	case 13: //add volume
		global.game_volume += 0.05;
		break;
    
    case 14: //load game
        if (file_exists("save_data.json")){
            scr_load_game();
            layer_set_visible("LoseLayer", false);
        } else {
            exit;
        }
        break;
}