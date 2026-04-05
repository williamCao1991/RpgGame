action = function() {
    var dropdown = instance_find(obj_class_change_dropdown, 0);

    if (dropdown != noone) {
        dropdown.menu_open = !dropdown.menu_open;
    }
};