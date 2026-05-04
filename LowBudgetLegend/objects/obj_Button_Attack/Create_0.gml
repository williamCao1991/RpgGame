action = function() {
    if (!instance_exists(obj_combat_switcher) || !instance_exists(obj_combat_manager)) exit;

    var _target = obj_combat_enemy.target_index;
    var _dmg = obj_combat_player.atk * 10;

    if (!obj_combat_manager.can_queue_action(1)) exit;

    obj_combat_manager.enqueue_combat(
        function(_dmg, _idx) {
            var _data = obj_combat_enemy.data;

            var _enemy;
            if (is_array(_data)) {
                _enemy = _data[_idx];
            } else {
                _enemy = _data;
            }

            _enemy.hp -= _dmg;
            obj_combat_player.data.eng = max(0, obj_combat_player.data.eng - 1);

            var _pos = obj_combat_enemy.enemy_positions[_idx];
            var _spr = obj_combat_enemy.enemy_sprites[_idx];

            var cx = (sprite_get_bbox_left(_spr) + sprite_get_bbox_right(_spr)) * 0.5;
            var cy = (sprite_get_bbox_top(_spr) + sprite_get_bbox_bottom(_spr)) * 0.5;

            var fx_x = _pos.ex + (cx - sprite_get_xoffset(_spr));
            var fx_y = _pos.ey + (cy - sprite_get_yoffset(_spr));

            var fx = instance_create_layer(fx_x, fx_y, "Instances", obj_attack_vfx);

            switch (global.player_class) {
                case "knight":
                    fx.image_xscale = 1.2;
                    fx.image_yscale = 1.2;
                    break;

                case "rogue":
                    fx.image_blend = c_red;
                    break;
            }

            var dmg_popup = instance_create_layer(fx_x, fx_y - 10, "Instances", obj_damage_popup);
            dmg_popup.text = string(floor(_dmg));
            dmg_popup.text_color = c_red;

            obj_combat_enemy.flash_timers[_idx] = 4;

            if (_enemy.hp <= 0 && is_array(_data)) {
                var _next = find_next_living_enemy(0);
                if (_next != -1) obj_combat_enemy.target_index = _next;
            }
        },
        [_dmg, _target],
        "Attack: 1 ENG",
        1
    );
}