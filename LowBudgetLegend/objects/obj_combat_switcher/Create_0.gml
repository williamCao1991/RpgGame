enemy_turn = 0;
damage_to_enemy = 0;
// Handles the player attacking: stores damage, switches to enemy turn, and starts a delay using an alarm
player_attack = function (_damage){
    damage_to_enemy=_damage;
    enemy_turn=1;
    alarm[0] = 40;
}