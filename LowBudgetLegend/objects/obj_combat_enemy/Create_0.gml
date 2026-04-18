// Retrieve the full enemy data array from the combat switcher
data = obj_combat_switcher.enemy_data; // array of enemy structs

flash_timers = []; // one flash timer per enemy
for (var _i = 0; _i < array_length(data); _i++) {
    array_push(flash_timers, 0);
}

// -------------------------------------------------------------------------
// Calculate enemy positions - spread vertically on the right side of the
// 320x180 room. Usable vertical range: y=15 to y=120 (above button bar).
// -------------------------------------------------------------------------
enemy_positions = [];

var _count   = array_length(data);
var _right_x = 250;        // horizontal anchor for all enemies
var _y_top   = 20;         // topmost enemy center
var _y_bot   = 110;        // bottommost enemy center

for (var _i = 0; _i < _count; _i++) {
    var _ey;
    if (_count == 1) {
        _ey = (_y_top + _y_bot) / 2;
    } else {
        _ey = _y_top + (_y_bot - _y_top) * (_i / (_count - 1));
    }
    array_push(enemy_positions, { ex: _right_x, ey: _ey });
}

// Which enemy is currently targeted (player clicks to change)
target_index = 0;

// Sprite assignment - set each enemy's display sprite from the struct name
enemy_sprites = [];
for (var _i = 0; _i < _count; _i++) {
    array_push(enemy_sprites, data[_i].sprite);
}

alarm[0] = 1;