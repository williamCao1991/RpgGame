data = obj_combat_switcher.enemy_data;

flash_timers = [];
enemy_positions = [];
enemy_sprites = [];
target_index = 0;

if (is_array(data)) {
    // =========================================================
    // NORMAL MULTI-ENEMY SETUP
    // =========================================================
    var _count   = array_length(data);
    var _right_x = 250;
    var _y_top   = 20;
    var _y_bot   = 110;

    for (var _i = 0; _i < _count; _i++) {
        array_push(flash_timers, 0);

        var _ey;
        if (_count == 1) {
            _ey = (_y_top + _y_bot) / 2;
        } else {
            _ey = _y_top + (_y_bot - _y_top) * (_i / (_count - 1));
        }

        var _ex = _right_x;

        // Per-enemy position/scale overrides
        if (variable_struct_exists(data[_i], "combat_x")) _ex = data[_i].combat_x;
        if (variable_struct_exists(data[_i], "combat_y")) _ey = data[_i].combat_y;
        if (variable_struct_exists(data[_i], "combat_scale")) {
            image_xscale = data[_i].combat_scale;
            image_yscale = data[_i].combat_scale;
        }

        array_push(enemy_positions, { ex: _ex, ey: _ey });
        array_push(enemy_sprites, data[_i].sprite);
    }

} else {
    // =========================================================
    // BOSS SETUP (single struct)
    // =========================================================
    array_push(flash_timers, 0);

    var _bx = variable_struct_exists(data, "combat_x") ? data.combat_x : 240;
    var _by = variable_struct_exists(data, "combat_y") ? data.combat_y : 92;

    // Actually position the enemy instance on screen
    x = _bx;
    y = _by;

    if (variable_struct_exists(data, "combat_scale")) {
        image_xscale = data.combat_scale;
        image_yscale = data.combat_scale;
    }

    if (variable_struct_exists(data, "sprite")) {
        sprite_index = data.sprite;
    }

    array_push(enemy_positions, { ex: _bx, ey: _by });
    array_push(enemy_sprites, sprite_index);
}

alarm[0] = 1;