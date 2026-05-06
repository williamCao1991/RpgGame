if (!instance_exists(obj_combat_manager) || !instance_exists(obj_combat_player)) exit;

if (obj_combat_manager.enemy_turn || !obj_combat_manager.can_queue_action(3) || obj_combat_player.data.hp >= obj_combat_player.data.hp_total) {
    image_alpha = 0.2;
} else {
    image_alpha = 1;
}