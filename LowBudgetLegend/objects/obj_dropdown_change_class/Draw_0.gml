if (menu_open) {
    
    // swap font for this room
    var old_font = draw_get_font();
    draw_set_font(fnt_small);
    
    for (var i = 0; i < array_length(options); i++) {
        
        var ox = x-50;
        var oy = y + i * menu_item_h;
        
        // hover effect
        if (point_in_rectangle(mouse_x, mouse_y, ox, oy, ox + menu_width, oy + menu_item_h)) {
            draw_set_color(c_dkgray);
        } else {
            draw_set_color(c_black);
        }
        
        draw_rectangle(ox, oy, ox + menu_width, oy + menu_item_h, false);
        
        draw_set_color(c_white);
        draw_text(ox + 5, oy + 5, options[i]);
    }
    // restore original font
    draw_set_font(old_font);
}
