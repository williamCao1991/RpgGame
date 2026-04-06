function scr_unlock_achievement(_id){
	// Only unlock and save data if the achievement is currently unlocked
	if (global.achievements_unlocked[_id] == false) {
		global.achievements_unlocked[_id] = true;
		scr_save_game();  // Auto-saves achievement
	}
}
