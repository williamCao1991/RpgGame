global.saveMessage = "";

// Initializing scroll variables for achievement list
scrollY = 0;
scrollTop = 0;
scrollBottom = noone;
dragData = 0;

// Set y cord of first item and last item in the list
scr_scrollable_set_First_Item_Position(id, 27); 
scr_scrollable_set_Last_Item_Position(id, 1046);

// Create an array for 5 achievemnts
// False = Locked, True = Unlocked
global.achievements_unlocked = [false, false, false, false, false];

// Call load funct immediately to see if achievements were already unlocked.
scr_load_game();

// Create usable counter for boss key collection
global.boss_unlock = 0;