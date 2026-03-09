draw_rectangle(slider_left, slider_y - 3, slider_right, slider_y + 3, false);
draw_self();

// draw the volume percent above the slider
var percent = round(global.game_volume * 100);
draw_text(slider_right + 15, slider_y - 10, string(percent) + "%");