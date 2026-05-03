// Mark boss as defeated if applicable
if (instance_exists(obj_combat_enemy)) {
    var _edata = obj_combat_enemy.data;
    if (!is_array(_edata) && variable_struct_exists(_edata, "is_boss") && _edata.is_boss && _edata.hp <= 0) {
        global.boss_defeated = true;
		scr_unlock_achievement(4); // Achievement ID 4: Unlocks when a boss is defeated
    }
}


// Clamp player hp to 1 minimum before saving return state
obj_combat_player.data.hp = max(1, obj_combat_player.data.hp);

global.return_hp        = obj_combat_player.data.hp;
global.return_hp_total  = obj_combat_player.data.hp_total;
global.return_eng       = obj_combat_player.data.eng;
global.return_eng_total = obj_combat_player.data.eng_total;

var _return_room = rm_stage_1; // safe fallback

if (instance_exists(obj_combat_switcher)) {
    _return_room = obj_combat_switcher.original_room;
} else if (variable_global_exists("combat_origin_room")) {
    _return_room = global.combat_origin_room;
}

// If returning to the boss room after a loss, reposition the player
// away from the boss so the collision doesn't immediately re-trigger
if (_return_room == rm_stage_4 && !global.boss_defeated) {
    global.return_x = 1000;
    global.return_y = 369;
}

// Unlock first kill achievement if combat was against normal enemies
if (is_array(obj_combat_enemy.data)) {
    global.achievements_unlocked[0] = true;
}

global.pending_save_on_return = true;  // flag to save once back in the stage

room_goto(_return_room);