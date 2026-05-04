if (instance_exists(obj_combat_switcher)) {
    obj_combat_switcher.reset_for_encounter();
} else {
    var _switcher = instance_create_depth(0, 0, 0, obj_combat_switcher);
    _switcher.player_data = other;
}

obj_combat_switcher.enemy_data = {
    name:        "Infernal Core",
    is_boss:     true,
    phase:       1,
    state:       "idle",
    hp:          1000,
    hp_total:    1000,
    enemy_atk:   4,
    sprite:      spr_boss_idle,
    intro_text:  "The Infernal Core awakens...",
    defeat_flag: "boss_defeated",
    combat_x:    240,
    combat_y:    92,
    combat_scale: 0.25
};

obj_combat_switcher.original_room = room;
global.combat_origin_room = room;

global.return_x         = other.x;
global.return_y         = other.y;
global.return_hp        = other.hp;
global.return_hp_total  = other.hp_total;
global.return_eng       = other.eng;
global.return_eng_total = other.eng_total;
global.return_room      = room;

room_goto(rm_combat_4);