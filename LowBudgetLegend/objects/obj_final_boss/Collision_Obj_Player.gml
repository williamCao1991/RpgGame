if (instance_exists(obj_combat_switcher)) exit;

var _switcher = instance_create_depth(0, 0, 0, obj_combat_switcher);

_switcher.player_data = Obj_Player;
_switcher.enemy_data = {
    name: "Infernal Core",
    is_boss: true,
    phase: 1,
    hp: 300,
    hp_total: 300,
    enemy_atk: 4,
    sprite: spr_final_boss,
    intro_text: "The Infernal Core awakens...",
    defeat_flag: "boss_defeated"
};

_switcher.original_room = room;

global.return_x = Obj_Player.x;
global.return_y = Obj_Player.y;
global.return_hp = Obj_Player.hp;
global.return_hp_total = Obj_Player.hp_total;
global.return_eng = Obj_Player.eng;
global.return_eng_total = Obj_Player.eng_total;
global.return_room = room;

room_goto(rm_combat_1);