var percent = round(global.game_volume * 100);
var text = string(percent) + "%";

// find center of the slider area
var center_x = (slider_left + slider_right) / 2;

// get text width
var tw = string_width(text);

// draw centered
draw_text(center_x - tw/3, slider_y - 15, text);