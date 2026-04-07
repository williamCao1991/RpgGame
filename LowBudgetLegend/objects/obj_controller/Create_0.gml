

if (!variable_global_exists("has_saved")) global.has_saved = false;
if (!variable_global_exists("is_loading_game")) global.is_loading_game = false;
if (!variable_global_exists("load_x")) global.load_x = undefined;
if (!variable_global_exists("load_y")) global.load_y = undefined;
if (!variable_global_exists("achievements_unlocked")) global.achievements_unlocked = [false, false, false, false, false];
if (!variable_global_exists("start_new_game")) global.start_new_game = false;

if (!variable_global_exists("paused"))
{
    global.paused = false;
}

if (!variable_global_exists("previous_room"))
{
    global.previous_room = rm_menu;
}

if (!variable_global_exists("saveMessage"))
{
    global.saveMessage = "";
}

if (!variable_global_exists("saveMessageTimer"))
{
    global.saveMessageTimer = 0;
}


// Local controller values
scrollY = 0;
scrollTop = 0;
scrollBottom = noone;
dragData = 0;

scr_scrollable_set_First_Item_Position(id, 27); 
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
