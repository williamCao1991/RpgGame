//calls object for dropdown menu for choosing class
action = function() {
    var dropdown = instance_find(obj_dropdown_change_class, 0);

    if (dropdown != noone) {
        dropdown.menu_open = !dropdown.menu_open;
    }
};