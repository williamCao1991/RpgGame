// Calculates randomized enemy damage, applies it to the player, then resets the turn and checks if combat should end
var _enemy_damage = obj_combat_enemy.data.enemy_atk * random_range(.7, 1.2);
obj_combat_player.data.hp -= _enemy_damage;

enemy_turn = 0;
if (check_for_end()) {
    alarm[2] = 60;
}