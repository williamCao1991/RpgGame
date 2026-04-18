var alpha = life / max_life;
var draw_text_value = text;

if (use_typewriter) {
    draw_text_value = string_copy(text, 1, visible_chars);
}

draw_set_font(fnt_small);
draw_set_alpha(alpha);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

// outline
draw_set_color(c_black);
draw_text(x - 1, y, draw_text_value);
draw_text(x + 1, y, draw_text_value);
draw_text(x, y - 1, draw_text_value);
draw_text(x, y + 1, draw_text_value);

// main text
draw_set_color(text_color);
draw_text(x, y, draw_text_value);

// reset
draw_set_alpha(1);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);