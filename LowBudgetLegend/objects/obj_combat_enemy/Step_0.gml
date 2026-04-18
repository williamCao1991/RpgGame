// Tick down per-enemy flash timers
var _count = array_length(flash_timers);
for (var _i = 0; _i < _count; _i++) {
    if (flash_timers[_i] > 0) {
        flash_timers[_i]--;
    }
}

// Click-to-target: detect mouse press and find which enemy was clicked
if (mouse_check_button_pressed(mb_left)) {
    var _mx = mouse_x;
    var _my = mouse_y;
    var _hit_radius = 16; // pixels from enemy center to count as a click

    for (var _i = 0; _i < array_length(data); _i++) {
        if (data[_i].hp <= 0) continue; // skip dead enemies
        var _ex = enemy_positions[_i].ex;
        var _ey = enemy_positions[_i].ey;
        var _dist = point_distance(_mx, _my, _ex, _ey);
        if (_dist <= _hit_radius) {
            target_index = _i;
            break;
        }
    }
}