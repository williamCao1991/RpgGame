//On enemy turn button is greyed out or If queue has items, charge not pressabl
if (obj_combat_manager.enemy_turn || !ds_queue_empty(obj_combat_switcher.combat_queue)) {
    image_alpha = .2;
} else {
    image_alpha = 1;
}