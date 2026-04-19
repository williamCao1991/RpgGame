// Draw all enemies with their individual health bars and a target highlight
var _bar_w = 40;
var _bar_h  = 6;
var _target_size = 42;

if (is_array(data)) {
    // =========================================================
    // NORMAL MULTI-ENEMY DRAW
    // =========================================================
    var _count = array_length(data);

    for (var _i = 0; _i < _count; _i++) {
        var _enemy = data[_i];
        if (_enemy.hp <= 0) continue;

        var _ex  = enemy_positions[_i].ex;
        var _ey  = enemy_positions[_i].ey;
        var _spr = enemy_sprites[_i];

        var _spr_w   = sprite_get_width(_spr);
        var _spr_h   = sprite_get_height(_spr);
        var _largest = max(_spr_w, _spr_h);
        var _scale   = _target_size / _largest;

        // Target highlight — pulsing cyan outline
        if (_i == target_index) {
            var _pulse = 0.5 + 0.5 * sin(current_time * 0.005);
            draw_set_color(c_aqua);
            draw_set_alpha(_pulse);
            draw_circle(_ex, _ey, 13, true);
			draw_circle(_ex, _ey, 13.5, true);
			draw_circle(_ex, _ey, 14, true);
			draw_circle(_ex, _ey, 14.5, true);
            draw_set_alpha(1);
            draw_set_color(c_white);
			
        }

        // Enemy sprite — flash red on hit
        var _blend = (flash_timers[_i] > 0) ? c_red : c_white;
        draw_sprite_ext(_spr, 0, _ex, _ey, _scale, _scale, 0, _blend, 1);

        // Health bar (below sprite)
        var _bar_x = _ex - _bar_w / 2;
        var _bar_y = _ey + (_spr_h * _scale * 0.5) + 2;
        draw_sprite_stretched(spr_health_box, 0, _bar_x, _bar_y, _bar_w, _bar_h);
        draw_sprite_stretched_ext(spr_health_box, 1, _bar_x, _bar_y,
            _bar_w * clamp(_enemy.hp / _enemy.hp_total, 0, 1), _bar_h, c_red, 1);
    }

} else {
    // =========================================================
    // BOSS DRAW (single struct)
    // =========================================================
    if (data.hp <= 0) exit;

    var _spr = sprite_index;
    var _spr_w   = sprite_get_width(_spr);
    var _spr_h   = sprite_get_height(_spr);
    var _largest = max(_spr_w, _spr_h);
    var _scale   = (_target_size * 2) / _largest; // boss gets double the display size

    var _ex = enemy_positions[0].ex;
    var _ey = enemy_positions[0].ey;

    // Flash red on hit
    var _blend = (flash_timers[0] > 0) ? c_red : c_white;
    draw_sprite_ext(_spr, 0, _ex, _ey, _scale, _scale, 0, _blend, 1);

    // Health bar
    var _bar_x = _ex - _bar_w / 2;
    var _bar_y = _ey + (_spr_h * _scale * 0.5) + 2;
    draw_sprite_stretched(spr_health_box, 0, _bar_x, _bar_y, _bar_w, _bar_h);
    draw_sprite_stretched_ext(spr_health_box, 1, _bar_x, _bar_y,
        _bar_w * clamp(data.hp / data.hp_total, 0, 1), _bar_h, c_red, 1);
}