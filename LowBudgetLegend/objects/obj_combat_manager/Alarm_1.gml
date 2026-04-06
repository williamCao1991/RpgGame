// Calculates randomized enemy damage, applies it to the player, then resets the turn and checks if combat should end
var _enemy_damage = obj_combat_enemy.data.enemy_atk * random_range(.7, 1.2);
obj_combat_player.data.hp -= _enemy_damage;
var px = obj_combat_player.x;
var py = obj_combat_player.y;

var fx = instance_create_layer(px + 30, py + 30, "Instances", obj_attack_vfx);

var dmg_popup = instance_create_layer(obj_combat_player.x + 30, obj_combat_player.y + 10, "Instances", obj_damage_popup);
dmg_popup.text = string(floor(_enemy_damage));
dmg_popup.text_color = c_red;

enemy_turn = 0;
if (check_for_end()) {
    alarm[2] = 60;
}