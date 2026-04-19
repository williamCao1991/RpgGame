// On enemy turn button is greyed out, or if queue has items, charge not pressable
if (!instance_exists(obj_combat_manager) || !instance_exists(obj_combat_switcher)) exit;

if (obj_combat_manager.enemy_turn || !ds_queue_empty(obj_combat_switcher.combat_queue)) {
    image_alpha = 0.2;
} else {
    image_alpha = 1;
}