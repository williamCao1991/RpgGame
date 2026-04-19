var alpha = life / 30;

draw_set_font(fnt_small);
draw_set_alpha(alpha);
draw_set_color(text_color);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

// outline
draw_set_color(c_black);
draw_text(x - 1, y, text);
draw_text(x + 1, y, text);
draw_text(x, y - 1, text);
draw_text(x, y + 1, text);

// main text
draw_set_color(text_color);
draw_text(x, y, text);

// reset
draw_set_alpha(1);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);