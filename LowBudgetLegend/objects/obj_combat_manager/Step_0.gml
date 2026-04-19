// Provides a functional delay between each action in the queue
if (processing_queue) {

    if (queue_delay > 0) {
        queue_delay--;
        exit;
    }

    if (!ds_queue_empty(obj_combat_switcher.combat_queue)) {
        var call = ds_queue_dequeue(obj_combat_switcher.combat_queue);
        funcall(call);
        queue_delay = queue_delay_max;
    } else {
        processing_queue = false;
        if (check_for_end()) {
            alarm[2] = 60;
        } else {
            enemy_turn = 1;
            alarm[1] = 60;
        }
    }
}