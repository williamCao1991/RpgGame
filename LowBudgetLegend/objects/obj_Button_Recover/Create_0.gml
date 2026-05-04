action = function () {
    if (!instance_exists(obj_combat_manager) || !instance_exists(obj_combat_player)) exit;
    if (!obj_combat_manager.can_queue_action(3)) exit;
    if (obj_combat_player.data.hp >= obj_combat_player.data.hp_total) exit;

    obj_combat_manager.enqueue_combat(
        obj_combat_manager.player_recover,
        [obj_combat_player.data.def, obj_combat_player.data.mag],
        "Recover: 3 ENG",
        3
    );
}