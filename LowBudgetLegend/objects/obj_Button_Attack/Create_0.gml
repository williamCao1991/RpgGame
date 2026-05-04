action = function() {
    if (!instance_exists(obj_combat_manager)) exit;

    var _target = obj_combat_enemy.target_index;
    var _dmg = obj_combat_player.atk * 10;

    if (!obj_combat_manager.can_queue_action(1)) exit;

    obj_combat_manager.enqueue_combat(
        function(_dmg, _idx) {

            var _data = obj_combat_enemy.data;
            var _enemy = is_array(_data) ? _data[_idx] : _data;

            _enemy.hp -= _dmg;

            // Spend energy HERE
            obj_combat_player.data.eng = max(0, obj_combat_player.data.eng - 1);

            // Centralized boss logic
            obj_combat_manager.check_boss_phase(_enemy);

            var pos = obj_combat_enemy.enemy_positions[_idx];
            var fx = instance_create_layer(pos.ex, pos.ey, "Instances", obj_attack_vfx);

            var popup = instance_create_layer(pos.ex, pos.ey - 10, "Instances", obj_damage_popup);
            popup.text = string(_dmg);
            popup.text_color = c_red;
        },
        [_dmg, _target],
        "Attack",
        1
    );
}