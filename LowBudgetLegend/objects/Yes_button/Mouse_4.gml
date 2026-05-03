if (file_exists("save_data.json")) {
    file_delete("save_data.json");
}

// Reset all globals for a clean new game
global.load_x             = undefined;
global.load_y             = undefined;
global.is_loading_game    = false;
global.has_saved          = false;
global.start_new_game     = true;
global.skip_loading       = true;
global.boss_defeated      = false;
global.boss_unlock        = 0;
global.combat_origin_room = rm_stage_1;
global.player_class       = "adventurer";
global.player_class_stats = {atk:2, def:2, agi:2, mag:2};
global.achievements_unlocked = [false, false, false, false, false];

global.class_unlocked = {
    adventurer: true,
    knight:     false,
    rogue:      false,
    wizard:     false
};

if (ds_exists(global.class_parts, ds_type_map)) {
    global.class_parts[? "knight_1"] = false;
    global.class_parts[? "knight_2"] = false;
    global.class_parts[? "knight_3"] = false;
    global.class_parts[? "rogue_1"]  = false;
    global.class_parts[? "rogue_2"]  = false;
    global.class_parts[? "rogue_3"]  = false;
    global.class_parts[? "wizard_1"] = false;
    global.class_parts[? "wizard_2"] = false;
    global.class_parts[? "wizard_3"] = false;
}

global.npc_data = {
    Intronpc1_met: false,
    caseynpc2_met: false,
    caseop1:       false,
    caseop2:       false,
    chester:       false,
    key_1:         false,
    key_2:         false,
    key_3:         false
};

// Hide popup and unblock UI
layer_set_visible("popup_SaveCheck", false);
global.ui_block = false;

if (!instance_exists(obj_controller)) {
    instance_create_depth(0, 0, 0, obj_controller);
}

global.return_room      = undefined;
global.return_x         = undefined;
global.return_y         = undefined;
global.return_hp        = undefined;
global.return_hp_total  = undefined;
global.return_eng       = undefined;
global.return_eng_total = undefined;

room_goto(rm_stage_1);
// Note: TutorialLayer should be shown in rm_stage_1's Room Start, not here