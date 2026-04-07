// Draws the object and a health bar that scales based on current HP relative to max HP
draw_self();

var _x = xstart;
var _y = ystart+50;
var _w = 40;
var _h = 10;

draw_sprite_stretched(spr_health_box, 0, _x, _y, _w, _h)
draw_sprite_stretched_ext(spr_health_box, 1, _x, _y, _w*(data.hp/data.hp_total), _h, c_green, 1);

// ENG bar
draw_sprite_stretched(spr_health_box, 0, _x, _y + 12, _w, _h);
draw_sprite_stretched_ext(spr_health_box, 1, _x, _y + 12, _w * (data.eng / data.eng_total), _h, c_blue, 1);