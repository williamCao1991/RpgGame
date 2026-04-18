data = obj_combat_switcher.enemy_data;

flash_timer = 0;

if (variable_struct_exists(data, "sprite")) {
    sprite_index = data.sprite;
}

if (!variable_struct_exists(data, "name")) {
    data.name = "Enemy";
}

if (!variable_struct_exists(data, "is_boss")) {
    data.is_boss = false;
}

if (!variable_struct_exists(data, "phase")) {
    data.phase = 1;
}

image_xscale = 1;
image_yscale = 1;

if (variable_struct_exists(data, "combat_scale")) {
    image_xscale = data.combat_scale;
    image_yscale = data.combat_scale;
}

if (variable_struct_exists(data, "combat_x")) {
    x = data.combat_x;
}

if (variable_struct_exists(data, "combat_y")) {
    y = data.combat_y;
}