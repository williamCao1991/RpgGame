//code test
depth = 99999999;

textbox_width = 1200;
textbox_height = 200;
border =  8;
line_sep = 28;
line_width = textbox_width - border*2;
textb_spr = spr_txt;
textb_img = 0;
text_img_spd = 6/60;

var x1 = 0;
var y1 = display_get_gui_height() -textbox_height;
var _w = display_get_gui_width();
var _h = display_get_gui_height();
display_set_gui_size(_w,_h);

gui_h = display_get_gui_height(); // or 209
gui_w = display_get_gui_width();// or 271

//text
page = 0;
page_number = 0;
text[0]= "";
text_length = string_length(text[0]);
draw_char = 0;
text_spd = .5;

//options
option[0] = "";
option_link_id[0] = -1;
option_pos = 0;
option_number = 0;

setup = false;
