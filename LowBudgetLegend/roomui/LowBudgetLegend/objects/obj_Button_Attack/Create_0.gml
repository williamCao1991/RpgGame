//adds a function call for player attack
action = function () {
    obj_combat_manager.enqueue_combat(obj_combat_manager.player_attack, [obj_combat_player.atk * 10], "Attack: 1 ENG");
}