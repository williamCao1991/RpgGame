var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);
var _desc_to_draw = ""; // Temporary holder for the description to show

draw_set_font(fnt_npc);

var _start_x = 0;
var _start_y = 0;
var _scale = 0.5;
var _line_h = string_height("W") * _scale; // Get height of a single line at 0.5 scale

var i = 0; 
var _draw_count = 0; // Keep track of which line we are actually drawing

repeat(ds_quest_number) {
    var stage = ds_quest[# 1, i];
    
    if (stage != -1) {
        var arr = ds_quest[# 2, i];
        
        if (stage < array_length(arr)) {
            var _quest_name = string_upper(ds_quest[# 0, i]);
            var _quest_objective = arr[stage];
            var _full_line = _quest_name + ": " + _quest_objective;
            
            // Calculate where this specific line is going to be drawn
            var _yy = _start_y + (_draw_count * _line_h);
            var _line_w = string_width(_full_line) * _scale;
            
            // --- HOVER DETECTION ---
            if (point_in_rectangle(_mx, _my, _start_x, _yy, _start_x + _line_w, _yy + _line_h)) {
                // If hovered, store the description (assuming it's in column index 3, change if needed)
                // If you don't have a desc column, you can use the objective: _quest_objective
                _desc_to_draw = ds_quest[# 3, i]; 
                
                // Optional: Draw a highlight behind the hovered quest
                draw_set_alpha(0.2);
                draw_rectangle_color(_start_x, _yy, _start_x + _line_w, _yy + _line_h, c_yellow, c_yellow, c_yellow, c_yellow, false);
                draw_set_alpha(1.0);
            }
            
            // Draw this specific line
            draw_text_transformed(_start_x, _yy, _full_line, _scale, _scale, 0);
            
            _draw_count++; 
        } else {
            ds_quest[# 1, i] = -1;
        }
    }
    i++;
}

// --- DRAW THE DESCRIPTION TOOLTIP ---
if (_desc_to_draw != "") {
    draw_set_halign(fa_left);
    var _box_w = 200;
    var _pad = 8;
    // Calculate height based on wrapped text
    var _box_h = string_height_ext(_desc_to_draw, -1, _box_w) * _scale + (_pad * 2);
    
    // Draw background box at mouse position
    draw_set_color(c_black);
    draw_set_alpha(0.8);
    draw_rectangle(_mx + 10, _my + 10, _mx + 10 + _box_w, _my + 10 + _box_h, false);
    
    // Draw description text
    draw_set_alpha(1.0);
    draw_set_color(c_white);
    draw_text_ext_transformed(_mx + 10 + _pad, _my + 10 + _pad, _desc_to_draw, -1, _box_w / _scale, _scale, _scale, 0);
}

// --- JUMPSCARE (Keep this at the very bottom so it covers the GUI) ---
if (jumpscare_active) {
    var _gui_w = display_get_gui_width();
    var _gui_h = display_get_gui_height();
    draw_sprite_stretched(Golden_Scar, 0, 0, 0, _gui_w, _gui_h);
}