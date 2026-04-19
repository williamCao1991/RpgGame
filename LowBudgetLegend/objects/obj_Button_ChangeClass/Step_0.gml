// On enemy turn button is greyed out
if (!instance_exists(obj_combat_manager)) exit;

if (obj_combat_manager.enemy_turn) {
    image_alpha = 0.2;
} else {
    image_alpha = 1;
}