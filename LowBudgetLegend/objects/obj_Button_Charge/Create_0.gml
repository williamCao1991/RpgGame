// Gain energy then end turn. charge() handles queue check and eng cap internally.
action = function () {
    obj_combat_manager.charge();
}