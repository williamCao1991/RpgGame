// Position the dropdown above the button only once when it opens
if (menu_open && !menu_positioned) {
    var btn = instance_find(obj_Button_ChangeClass, 0);
    if (btn != noone) {
        x = btn.x;
        y = btn.y - (array_length(options) * menu_item_h); // positions menu above button
        menu_positioned = true; //mark as positioned
    }
}

// Check for clicks on the dropdown menu
if (menu_open && mouse_check_button_pressed(mb_left)) {
    var clicked = false;
    
    for (var i = 0; i < array_length(options); i++) { //x and y position for each menu item
        var ox = x-50;
        var oy = y + i * menu_item_h;

        //checks for mouse hovering over item
        if (point_in_rectangle(mouse_x, mouse_y, ox, oy, ox + menu_width, oy + menu_item_h)) {
            selected_option = i;
            clicked = true;
            
            var selected = options[i];
            
            if (
                (selected == "adventurer") ||
                (selected == "knight" && global.class_unlocked.knight) ||
                (selected == "rogue" && global.class_unlocked.rogue) ||
                (selected == "wizard" && global.class_unlocked.wizard)
            ) {
                with (obj_combat_manager) {
                    player_change_class(selected);
                }
            }
        }
    }
    
    // Close menu if any option was clicked
    if (clicked) {
        menu_open = false; //close the menu
        menu_positioned = false; // reset for next time
    }
}