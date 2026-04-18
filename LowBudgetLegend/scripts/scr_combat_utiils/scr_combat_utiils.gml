// Returns true if all enemies are dead or the player is dead.
function check_for_end() {
    if (obj_combat_player.data.hp <= 0) return true;

    var _enemies = obj_combat_enemy.data;
    for (var _i = 0; _i < array_length(_enemies); _i++) {
        if (_enemies[_i].hp > 0) return false;
    }
    return true;
}

// Returns the index of the next living enemy at or after start_index, or -1 if none.
function find_next_living_enemy(_start) {
    var _enemies = obj_combat_enemy.data;
    var _count   = array_length(_enemies);
    for (var _i = _start; _i < _count; _i++) {
        if (_enemies[_i].hp > 0) return _i;
    }
    return -1;
}
