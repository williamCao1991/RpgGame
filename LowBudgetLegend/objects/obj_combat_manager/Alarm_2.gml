// Resets player hp/energy then returns the game to the room where combat was initiated
global.return_hp = obj_combat_player.data.hp;
global.return_hp_total = obj_combat_player.data.hp_total;
global.return_eng = obj_combat_player.data.eng;
global.return_eng_total = obj_combat_player.data.eng_total;

var _return_room = rm_stage_1; // safe fallback

if (instance_exists(obj_combat_switcher)) {
    _return_room = obj_combat_switcher.original_room;
} else if (variable_global_exists("combat_origin_room")) {
    _return_room = global.combat_origin_room;
}

room_goto(_return_room);