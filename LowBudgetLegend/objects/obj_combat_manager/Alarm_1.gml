var _enemies = obj_combat_enemy.data;
var _idx     = current_attacker_index;

if (_idx >= 0 && _idx < array_length(_enemies) && _enemies[_idx].hp > 0) {
	var _enemy = _enemies[_idx];

    var _enemy_damage;
    if (_enemy.eng == 0) {
        _enemy_damage = _enemy.atk;
    } else {
        _enemy_damage = max(_enemy.atk, _enemy.atk * (_enemy.eng * 0.5));
    }
	
    obj_combat_player.data.hp -= _enemy_damage;

    var px = obj_combat_player.x;
    var py = obj_combat_player.y;
    instance_create_layer(px + 30, py + 30, "Instances", obj_attack_vfx);

	var dmg_popup = instance_create_layer(px + 30, py + 10, "Instances", obj_damage_popup);
	dmg_popup.text = string(floor(_enemy_damage));
	dmg_popup.text_color = c_red;
}

var _next = find_next_living_enemy(_idx + 1);

if (_next != -1) {
    current_attacker_index = _next;
    alarm[1] = 40;
} else {
    enemy_turn = 0;
    current_attacker_index = 0;
    if (check_for_end()) alarm[2] = 60;
}