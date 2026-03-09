draw_text(slider_left, y - 30, "Volume: " + string(round(global.game_volume * 100)) + "%");
draw_rectangle(slider_left, y - 3, slider_right, y + 3, false);
draw_self();