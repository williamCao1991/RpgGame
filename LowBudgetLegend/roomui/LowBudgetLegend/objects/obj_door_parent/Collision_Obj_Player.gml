if (is_active && global.door_cooldown <= 0) {
    if (target_room != noone) {
        is_active = false;

        global.spawn_x = target_x;
        global.spawn_y = target_y;
        global.spawn_from_door = true;
        global.door_cooldown = 20;

        room_goto(target_room);
    } else {
        show_debug_message("Door has no target room set yet.");
    }
}