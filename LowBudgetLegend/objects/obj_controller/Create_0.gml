// destroy duplicate controller instances after room changes
if (instance_number(obj_controller) > 1) {
    instance_destroy();
    exit;
}

// globals that should only be initialized once
if (!variable_global_exists("paused")) {
    global.paused = false;
}

if (!variable_global_exists("previous_room")) {
    global.previous_room = rm_menu;
}

if (!variable_global_exists("saveMessage")) {
    global.saveMessage = "";
}

if (!variable_global_exists("saveMessageTimer")) {
    global.saveMessageTimer = 0;
}

if (!variable_global_exists("achievements_unlocked")) {
    global.achievements_unlocked = [false, false, false, false, false];
}

if (!variable_global_exists("boss_unlock")) {
    global.boss_unlock = 0;
}

if (!variable_global_exists("player_class")) {
    global.player_class = "adventurer";
}

if (!variable_global_exists("player_class_stats")) {
    global.player_class_stats = {
        atk: 2,
        def: 2,
        agi: 2,
        mag: 2
    };
}

if (!variable_global_exists("class_parts")) {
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
}

if (!variable_global_exists("class_unlocked")) {
    global.class_unlocked = {
        adventurer: true,
        knight: false,
        rogue: false,
        wizard: false
    };
}

if (!variable_global_exists("spawn_from_door")) global.spawn_from_door = false;
if (!variable_global_exists("spawn_x")) global.spawn_x = 0;
if (!variable_global_exists("spawn_y")) global.spawn_y = 0;
    if (!variable_global_exists("door_cooldown")) global.door_cooldown = 0;

if (!variable_global_exists("combat_origin_room")) {
    global.combat_origin_room = rm_stage_1;
}

if (!instance_exists(obj_quest)) {
    instance_create_depth(0, 0, 0, obj_quest);
}

// local controller vars
scrollY = 0;
scrollTop = 0;
scrollBottom = noone;
dragData = 0;
scroll_needs_init = true;

scr_scrollable_set_First_Item_Position(id, 27); 
scr_scrollable_set_Last_Item_Position(id, 1046);


// leave this disabled for now unless you want save-loading on startup
scr_load_globals_only();