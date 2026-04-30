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
		layer_set_visible("PauseLayer", false);
		break;
		
	case 7: // Save Game
		scr_save_game();
		break;
	
	case 8: // Exit game
		// Hide the pause layer
        layer_set_visible("PauseLayer", false);

        // Go to main menu room
        room_goto(rm_menu);
		break;
	
	case 9: // Achievement page
		global.previous_room = room;
		global.pre_achievements_x = Obj_Player.x;
		global.pre_achievements_y = Obj_Player.y;
		room_goto(rm_achievements_page);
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
}