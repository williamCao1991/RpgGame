//adds a function call for player attack
action = function () {
    obj_combat_manager.enqueue_combat(obj_combat_manager.player_attack, [obj_combat_player.data.atk * 10]);
}