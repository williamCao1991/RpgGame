draw_self();

var _w = 80;
var _h = 10;

// keep the visual horizontal alignment you liked
var _x = x - _w * 0.20;

// fixed position under the character
var _y = y + 55;

var hp_ratio = clamp(data.hp / data.hp_total, 0, 1);

// background
draw_sprite_stretched(spr_health_box, 0, _x, _y, _w, _h);

// fill
draw_sprite_stretched_ext(
    spr_health_box,
    1,
    _x,
    _y,
    _w * hp_ratio,
    _h,
    c_green,
    1
);