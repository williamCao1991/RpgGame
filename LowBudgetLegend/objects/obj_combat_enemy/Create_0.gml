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