// Draw all enemies with their individual health bars and a target highlight
var _count = array_length(data);
var _bar_w  = 40;
var _bar_h  = 6;
var _target_size = 42;

for (var _i = 0; _i < _count; _i++) {
    var _enemy = data[_i];

    // Skip fully dead enemies (optional: could hide them outright)
    if (_enemy.hp <= 0) continue;

    var _ex = enemy_positions[_i].ex;
    var _ey = enemy_positions[_i].ey;
    var _spr = enemy_sprites[_i];

	// Calculate scale based on largest dimension for uniform sizing
    var _spr_w   = sprite_get_width(_spr);
    var _spr_h   = sprite_get_height(_spr);
    var _largest = max(_spr_w, _spr_h);
    var _scale   = _target_size / _largest;
	
    // Target highlight ring
    if (_i == target_index) {
        draw_set_color(c_yellow);
        draw_set_alpha(0.5);
        draw_circle(_ex, _ey, 14, true);
        draw_set_alpha(1);
        draw_set_color(c_white);
    }

    // Enemy sprite — _scale applied, flash red on hit
    var _blend = (flash_timers[_i] > 0) ? c_red : c_white;
    draw_sprite_ext(_spr, 0, _ex, _ey, _scale, _scale, 0, _blend, 1);

    // Health bar (below sprite)
    var _bar_x = _ex - _bar_w / 2;
    var _bar_y = _ey + (_spr_h * _scale * 0.5) + 2;
    draw_sprite_stretched(spr_health_box, 0, _bar_x, _bar_y, _bar_w, _bar_h);
    draw_sprite_stretched_ext(spr_health_box, 1, _bar_x, _bar_y,
        _bar_w * clamp(_enemy.hp / _enemy.hp_total, 0, 1), _bar_h, c_red, 1);
}
