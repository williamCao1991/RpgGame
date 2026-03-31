
// Delete old save file (start fresh)
if (file_exists("save_data.json"))
{
    file_delete("save_data.json");
}

// Clear any loaded position
global.load_x = undefined;
global.load_y = undefined;

// Optional: reset achievements too
global.achievements_unlocked = [false, false, false, false, false];

// Make sure we are NOT loading a save
global.is_loading_game = false;

// Go to beginning of the game
room_goto(rm_stage_1);