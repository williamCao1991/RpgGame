//a hotkey for automatically opening combat
if(instance_exists(obj_combat_switcher)) exit;
            
var _switcher = instance_create_depth(0,0,0,obj_combat_switcher);

_switcher.player_data = self;
_switcher.enemy_data = {
    hp: Obj_Enemy.hp,
    hp_total: Obj_Enemy.hp_total,
    enemy_atk: Obj_Enemy.enemy_atk,
};
_switcher.original_room = room;

global.return_x = x;
global.return_y = y;
global.return_hp = hp;
global.return_hp_total = hp_total;
global.return_eng = eng;
global.return_eng_total = eng_total;
global.return_room = room;

room_goto(rm_combat_1)