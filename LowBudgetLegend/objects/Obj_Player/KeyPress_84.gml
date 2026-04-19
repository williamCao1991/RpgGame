if (instance_exists(obj_combat_switcher)) {
    // switcher already exists (persistent), just rebuild for this room
    obj_combat_switcher.build_encounter(room);
} else {
    var _switcher = instance_create_depth(0, 0, 0, obj_combat_switcher);
    _switcher.build_encounter(room);
    _switcher.player_data = self;
}

global.return_x         = x;
global.return_y         = y;
global.return_hp        = hp;
global.return_hp_total  = hp_total;
global.return_eng       = eng;
global.return_eng_total = eng_total;
global.return_room      = room;
global.combat_origin_room = room;

room_goto(rm_combat_1);