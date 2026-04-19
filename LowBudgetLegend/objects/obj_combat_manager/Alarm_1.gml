var _enemies = obj_combat_enemy.data;
var _idx     = current_attacker_index;

// --- Determine damage and attack name for this attacker ---
var _enemy_damage = 0;
var _attack_name  = "";
var _slow_boss_text = false;

if (is_array(_enemies)) {
    // =========================================================
    // NORMAL MULTI-ENEMY LOGIC
    // =========================================================
    if (_idx >= 0 && _idx < array_length(_enemies) && _enemies[_idx].hp > 0) {
        var _enemy = _enemies[_idx];

        if (_enemy.eng == 0) {
            _enemy_damage = _enemy.atk;
        } else {
            _enemy_damage = max(_enemy.atk, _enemy.atk * (_enemy.eng * 0.5));
        }

        _attack_name = "Attack";

        obj_combat_player.data.hp -= _enemy_damage;

        var px = obj_combat_player.x;
        var py = obj_combat_player.y;
        instance_create_layer(px + 30, py + 30, "Instances", obj_attack_vfx);

        var dmg_popup = instance_create_layer(px + 30, py + 10, "Instances", obj_damage_popup);
        dmg_popup.text = string(floor(_enemy_damage));
        dmg_popup.text_color = c_red;
    }

    var _next = find_next_living_enemy(_idx + 1);

    if (_next != -1) {
        current_attacker_index = _next;
        alarm[1] = 40;
    } else {
        enemy_turn = 0;
        current_attacker_index = 0;
        if (check_for_end()) alarm[2] = 60;
    }

} else {
    // =========================================================
    // BOSS LOGIC (struct, rm_combat_4)
    // =========================================================
    var _edata = _enemies;

    if (_edata.is_boss) {
        // === PHASE 2 NUKE RESOLVE ===
        if (_edata.phase == 2 && _edata.state == "charging") {
            _edata.state = "nuke";
            obj_combat_enemy.sprite_index = spr_boss_power;

            var _cataclysm_damage = 30;
            _enemy_damage = _cataclysm_damage;
            _attack_name = "Cataclysm";
            _slow_boss_text = true;

            switch (global.player_class) {
                case "knight":
                    _enemy_damage = _cataclysm_damage * 0.6;
                    break;

                case "rogue":
                    if (random(1) < 0.5) {
                        _enemy_damage = 0;
                    } else {
                        _enemy_damage = _cataclysm_damage;
                    }
                    break;

                case "wizard":
                    _enemy_damage = _cataclysm_damage;
                    break;
            }
            _enemy_damage = floor(_enemy_damage);

            _edata.state = "idle";
            obj_combat_enemy.sprite_index = spr_phase2_idle;
        } else {
            var choice = irandom(2);

            // === PHASE 1 ===
            if (_edata.phase == 1) {
                switch (choice) {
                    case 0:
                        _enemy_damage = _edata.enemy_atk * random_range(0.9, 1.2);
                        _attack_name = "Claw Swipe";
                        break;

                    case 1:
                        _enemy_damage = _edata.enemy_atk * random_range(1.2, 1.5);
                        _attack_name = "Heavy Slam";
                        break;

                    case 2:
                        _enemy_damage = _edata.enemy_atk * random_range(0.8, 1.0);
                        obj_combat_player.data.eng = max(0, obj_combat_player.data.eng - 2);
                        _attack_name = "Energy Drain";
                        break;
                }

                _slow_boss_text = true;
                obj_combat_enemy.sprite_index = spr_boss_atk;
            } else {
                // === PHASE 2 ===
                switch (choice) {
                    case 0:
                        _enemy_damage = _edata.enemy_atk * random_range(1.1, 1.4);
                        _attack_name = "Inferno Slash";
                        _slow_boss_text = true;
                        obj_combat_enemy.sprite_index = spr_boss_atk;
                        break;

                    case 1:
                        _enemy_damage = 0;
                        _attack_name = "The Infernal Core gathers power...";
                        _slow_boss_text = true;
                        _edata.state = "charging";
                        obj_combat_enemy.sprite_index = spr_boss_charge;
                        break;

                    case 2:
                        _enemy_damage = _edata.enemy_atk * random_range(1.0, 1.2);
                        obj_combat_player.data.eng = max(0, obj_combat_player.data.eng - 3);
                        _attack_name = "Soul Burn";
                        _slow_boss_text = true;
                        obj_combat_enemy.sprite_index = spr_boss_atk;
                        break;
                }
            }
        }
    } else {
        // Normal single enemy (struct fallback)
        _enemy_damage = _edata.enemy_atk * random_range(0.7, 1.2);
        _attack_name = "Attack";
    }

    // --- Apply damage ---
    obj_combat_player.data.hp -= _enemy_damage;

    // --- Visuals ---
    var px = obj_combat_player.x;
    var py = obj_combat_player.y;

    instance_create_layer(px + 30, py + 30, "Instances", obj_attack_vfx);

    var dmg_popup = instance_create_layer(px + 30, py + 10, "Instances", obj_damage_popup);
    dmg_popup.text = _attack_name + ": " + string(floor(_enemy_damage));
    dmg_popup.text_color = c_red;

    // Slower typewriter text for boss attacks
    if (_slow_boss_text) {
        dmg_popup.use_typewriter = true;
        dmg_popup.visible_chars = 0;
        dmg_popup.char_timer = 0;
        dmg_popup.char_speed = 0.45;
        dmg_popup.life = max(90, string_length(dmg_popup.text) * 3);
        dmg_popup.vsp = -0.2;
        dmg_popup.hsp = 0;
    }

    // --- Reset turn ---
    enemy_turn = 0;

    // Return boss to idle AFTER attack animation
    if (_edata.is_boss && _edata.state != "charging") {
        if (_edata.phase == 1)
            obj_combat_enemy.sprite_index = spr_boss_idle;
        else
            obj_combat_enemy.sprite_index = spr_phase2_idle;
    }

    // --- End check ---
    if (check_for_end()) {
        enemy_turn = 1; // lock player out of buttons while combat ends
        alarm[2] = 60;
    }
}