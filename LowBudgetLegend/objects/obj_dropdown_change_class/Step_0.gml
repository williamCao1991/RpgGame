// Only position dropdown once when menu opens
if (menu_open && !menu_positioned) {
    var btn = instance_find(obj_Button_ChangeClass, 0);
    if (btn != noone) {
        x = btn.x;
        y = btn.y - (array_length(options) * menu_item_h); // above button
        menu_positioned = true;
    }
}

// Check clicks
if (menu_open && mouse_check_button_pressed(mb_left)) {
    var clicked = false;
    
    for (var i = 0; i < array_length(options); i++) {
        var ox = x-50;
        var oy = y + i * menu_item_h;

        if (point_in_rectangle(mouse_x, mouse_y, ox, oy, ox + menu_width, oy + menu_item_h)) {
            selected_option = i;
            clicked = true;
            
            // Call the class change function
            obj_combat_manager.player_change_class(options[i]);
            var combat = instance_find(obj_combat_player, 0); // get first combat instance in the room
            if (combat != noone) {
                combat.sync_stats_from_player(); // now call the instance method safely
            }
        }
    }
    
    // Close menu if any option was clicked
    if (clicked) {
        menu_open = false;
        menu_positioned = false; // reset for next time
    }
}