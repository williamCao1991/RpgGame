enemy_turn = 0;
damage_to_enemy = 0;
// Handles the player attacking: stores damage, switches to enemy turn, and starts a delay using an alarm
player_attack = function(_damage) {
    damage_to_enemy = _damage;
    enemy_turn = 1;
    alarm[0] = 40;
}

// Checks if combat should end by seeing if either the player or enemy has 0 or less HP
check_for_end = function () {
    return (obj_combat_enemy.data.hp <= 0 || obj_combat_player.data.hp <= 0)
}
