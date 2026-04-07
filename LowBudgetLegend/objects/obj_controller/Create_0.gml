// Check if the global variable "paused" exists
// If not, create it and set it to false (game starts unpaused)
if (!variable_global_exists("paused"))
{
    global.paused = false;
}

// Check if the global variable "previous_room" exists
// If not, set it to the main menu as a default value
if (!variable_global_exists("previous_room"))
{
    global.previous_room = rm_menu;
}

// Check if the global variable "saveMessage" exists
// If not, initialize it as an empty string (no message shown)
if (!variable_global_exists("saveMessage"))
{
    global.saveMessage = "";
}

// Check if the global variable "saveMessageTimer" exists
// If not, initialize it to 0 (no active timer)
if (!variable_global_exists("saveMessageTimer"))
{
    global.saveMessageTimer = 0;
}

// Initializing scroll variables for the achievement list
// These control how the list moves when scrolling
scrollY = 0;
scrollTop = 0;
scrollBottom = noone;
dragData = 0;

// Set the starting Y position of the first item in the list
scr_scrollable_set_First_Item_Position(id, 27); 

// Set the ending Y position of the last item in the list
scr_scrollable_set_Last_Item_Position(id, 1046);

// Create an array to track 5 achievements
// false = locked, true = unlocked
if (!variable_global_exists("achievements_unlocked"))
{
	global.achievements_unlocked = [false, false, false, false, false];
}

// Create usable counter for boss key collection
global.boss_unlock = 0;

// Load saved achievement data (if it exists) when the game starts
scr_load_game();

// initializes player stats as adventurer
global.player_class = "adventurer";

global.player_class_stats = {
    atk: 2,
    def: 2,
    agi: 2,
    mag: 2
};

global.class_parts = ds_map_create();

global.class_parts[? "knight_1"] = false;
global.class_parts[? "knight_2"] = false;
global.class_parts[? "knight_3"] = false;

global.class_parts[? "rogue_1"] = false;
global.class_parts[? "rogue_2"] = false;
global.class_parts[? "rogue_3"] = false;

global.class_parts[? "wizard_1"] = false;
global.class_parts[? "wizard_2"] = false;
global.class_parts[? "wizard_3"] = false;

global.class_unlocked = {
    adventurer: true,
    knight: false,
    rogue: false,
    wizard: false
};