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
draw_sprite_stretched_ext(spr_health_box, 1, _x, _y, _w * hp_ratio, _h, c_green, 1);


// ENG bar
draw_sprite_stretched(spr_health_box, 0, _x, _y + 12, _w, _h);
draw_sprite_stretched_ext(spr_health_box, 1, _x, _y + 12, _w * (data.eng / data.eng_total), _h, c_blue, 1);

// HP text
draw_set_font(fnt_small);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

var tx = _x + (_w * 0.5);
var ty = _y + _h - 6;
var hp_txt = string(floor(data.hp)) + " / " + string(floor(data.hp_total)); // Changed to hp_txt to avoid error


//ENG Text
var ex = _x + (_w * 0.5);
var ey = _y + 2 * _h;
var eng_txt = string(floor(data.eng)) + " / " + string(floor(data.eng_total));


// outline
draw_set_color(c_black);
draw_text(tx - 1, ty, hp_txt);
draw_text(tx + 1, ty, hp_txt);
draw_text(tx, ty - 1, hp_txt);
draw_text(tx, ty + 1, hp_txt);
draw_text(ex - 1, ey, eng_txt);
draw_text(ex + 1, ey, eng_txt);
draw_text(ex, ey - 1, eng_txt);
draw_text(ex, ey + 1, eng_txt);

// main text
draw_set_color(c_white);
draw_text(tx, ty, hp_txt);
draw_text(ex, ey, eng_txt);

// reset draw settings
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);
draw_set_alpha(1);