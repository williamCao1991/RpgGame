enemy_turn = 0;
damage_to_enemy = 0;
// Handles the player attacking: stores damage, switches to enemy turn, and starts a delay using an alarm
player_attack = function(_damage) {
    damage_to_enemy = _damage;
    enemy_turn = 1;
    alarm[0] = 40;
}
player_change_class = function(class) {
    if class == "adventurer" {
        Obj_Player.atk = 2;
        Obj_Player.def = 2;
        Obj_Player.agi = 2;
        Obj_Player.mag = 2;
    } else if class == "knight" {
        Obj_Player.atk = 3;
        Obj_Player.def = 5;
        Obj_Player.agi = 2;
        Obj_Player.mag = 2;
    } else if class == "rogue" {
        Obj_Player.atk = 3;
        Obj_Player.def = 3;
        Obj_Player.agi = 5;
        Obj_Player.mag = 1;
    } else if class == "wizard" {
        Obj_Player.atk = 5;
        Obj_Player.def = 1;
        Obj_Player.agi = 1;
        Obj_Player.mag = 5;
    }
}

// Checks if combat should end by seeing if either the player or enemy has 0 or less HP
check_for_end = function () {
    return (obj_combat_enemy.data.hp <= 0 || obj_combat_player.data.hp <= 0)
}
