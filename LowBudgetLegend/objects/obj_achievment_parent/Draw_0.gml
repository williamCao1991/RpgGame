draw_self();

draw_set_color(c_black);

draw_set_font(fnt_achievement_text);

draw_set_halign(fa_center);
draw_set_valign(fa_middle);

draw_text(x + 640, y + 30, string(achievement_title) + "");

draw_text(x + 640, y + 115, string(achievement_desc) + "");

draw_set_halign(fa_left);
draw_set_valign(fa_top);

