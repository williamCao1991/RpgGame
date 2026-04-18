// Gain 3x MAG as energy, then end turn
action = function() {
    var _data = obj_combat_player.data;

    // Only charge if no other actions have been taken (eng hasn't changed)
    _data.eng = min(_data.eng + (_data.mag * 3), _data.eng_total);

    obj_combat_manager.start_enemy_turn();
}