// Returns true if all enemies are dead or the player is dead.
function check_for_end() {
    if (obj_combat_player.data.hp <= 0) return true;

    var _enemies = obj_combat_enemy.data;

    // Boss is a struct, not an array
    if (!is_array(_enemies)) {
        return (_enemies.hp <= 0);
    }

    for (var _i = 0; _i < array_length(_enemies); _i++) {
        if (_enemies[_i].hp > 0) return false;
    }
    return true;
}

// Returns the index of the next living enemy at or after start_index, or -1 if none.
// For boss fights (struct data), always returns 0 if boss is alive, -1 if dead.
function find_next_living_enemy(_start) {
    var _enemies = obj_combat_enemy.data;

    if (!is_array(_enemies)) {
        return (_start == 0 && _enemies.hp > 0) ? 0 : -1;
    }

    var _count = array_length(_enemies);
    for (var _i = _start; _i < _count; _i++) {
        if (_enemies[_i].hp > 0) return _i;
    }
    return -1;
}