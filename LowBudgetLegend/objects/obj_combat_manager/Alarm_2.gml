// Mark boss as defeated if applicable
if (instance_exists(obj_combat_enemy)) {
    var _edata = obj_combat_enemy.data;
    if (!is_array(_edata) && variable_struct_exists(_edata, "is_boss") && _edata.is_boss && _edata.hp <= 0) {
        global.boss_defeated = true;
        scr_unlock_achievement(4);
        layer_set_visible("WinLayer", true);
    }
}

if (obj_combat_player.data.hp > 0) {
    obj_combat_player.data.hp = max(1, obj_combat_player.data.hp);
    global.return_hp        = obj_combat_player.data.hp;
    global.return_hp_total  = obj_combat_player.data.hp_total;
    global.return_eng       = obj_combat_player.data.eng;
    global.return_eng_total = obj_combat_player.data.eng_total;

    var _return_room = rm_stage_1;
    if (instance_exists(obj_combat_switcher)) {
        _return_room = obj_combat_switcher.original_room;
    } else if (variable_global_exists("combat_origin_room")) {
        _return_room = global.combat_origin_room;
    }

    if (_return_room == rm_stage_4 && !global.boss_defeated) {
        global.return_x = 1000;
        global.return_y = 369;
    }

    // Achievement ID 0: First enemy killed (awarded on surviving combat)
    scr_unlock_achievement(0);

    global.pending_save_on_return = true;
    room_goto(_return_room);
} else {
    layer_set_visible("LoseLayer", true);
}