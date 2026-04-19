action = function() {
    if (!instance_exists(obj_combat_switcher) || !instance_exists(obj_combat_manager)) exit;

    while (!ds_queue_empty(obj_combat_switcher.combat_queue)) {
        obj_combat_manager.funcall(ds_queue_dequeue(obj_combat_switcher.combat_queue));
    }
    obj_combat_manager.processing_queue = false;

    if (check_for_end()) {
        obj_combat_manager.alarm[2] = 60;
    } else {
        obj_combat_manager.start_enemy_turn();
    }
}