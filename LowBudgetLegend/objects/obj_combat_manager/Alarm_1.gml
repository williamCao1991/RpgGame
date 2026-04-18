var _edata = obj_combat_enemy.data;
var _enemy_damage = 0;
var _attack_name = "";

if (_edata.is_boss) {
    var choice = irandom(2);

    if (_edata.phase == 1) {
        switch (choice) {
            case 0:
                _enemy_damage = _edata.enemy_atk * random_range(0.9, 1.2);
                _attack_name = "Claw Swipe";
                break;

            case 1:
                _enemy_damage = _edata.enemy_atk * random_range(1.2, 1.5);
                _attack_name = "Heavy Slam";
                break;

            case 2:
                _enemy_damage = _edata.enemy_atk * random_range(0.8, 1.0);
                obj_combat_player.data.eng = max(0, obj_combat_player.data.eng - 2);
                _attack_name = "Energy Drain";
                break;
        }
    } else {
        switch (choice) {
            case 0:
                _enemy_damage = _edata.enemy_atk * random_range(1.1, 1.4);
                _attack_name = "Inferno Slash";
                break;

            case 1:
                _enemy_damage = _edata.enemy_atk * random_range(1.4, 1.8);
                _attack_name = "Cataclysm";
                break;

            case 2:
                _enemy_damage = _edata.enemy_atk * random_range(1.0, 1.2);
                obj_combat_player.data.eng = max(0, obj_combat_player.data.eng - 3);
                _attack_name = "Soul Burn";
                break;
        }
    }
} else {
    _enemy_damage = _edata.enemy_atk * random_range(0.7, 1.2);
    _attack_name = "Attack";
}

obj_combat_player.data.hp -= _enemy_damage;

var px = obj_combat_player.x;
var py = obj_combat_player.y;

instance_create_layer(px + 30, py + 30, "Instances", obj_attack_vfx);

var dmg_popup = instance_create_layer(obj_combat_player.x + 30, obj_combat_player.y + 10, "Instances", obj_damage_popup);
dmg_popup.text = _attack_name + ": " + string(floor(_enemy_damage));
dmg_popup.text_color = c_red;

enemy_turn = 0;

if (check_for_end()) {
    alarm[2] = 60;
}