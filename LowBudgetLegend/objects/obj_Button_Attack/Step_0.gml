if (!instance_exists(obj_combat_manager) || !instance_exists(obj_combat_player)) exit;

if (obj_combat_manager.enemy_turn || !obj_combat_manager.can_queue_action(1)) {
    image_alpha = 0.2;
} else {
    image_alpha = 1;
}