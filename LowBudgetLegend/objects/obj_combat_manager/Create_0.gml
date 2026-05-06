enemy_turn = 0;
damage_to_enemy = 0;
attack_vfx_sprite = -1;
current_attacker_index = 0;
first_turn = true;

processing_queue = false;
queue_delay = 0;
queue_delay_max = 10;

// NEW: tracks reserved energy
queued_energy_cost = 0;

// ================= ENERGY SYSTEM =================

get_available_energy = function() {
    return max(0, obj_combat_player.data.eng - queued_energy_cost);
}

can_queue_action = function(_cost) {
    if (!instance_exists(obj_combat_player)) return false;
    return get_available_energy() >= _cost;
}

// ================= QUEUE SYSTEM =================

enqueue_combat = function(_func, _args, _display, _cost = 0) {
    if (!instance_exists(obj_combat_switcher) || !instance_exists(obj_combat_player)) return false;

    if (get_available_energy() < _cost) return false;

    queued_energy_cost += _cost;

    var call = {
        func: _func,
        args: _args,
        display: _display,
        cost: _cost
    }

    ds_queue_enqueue(obj_combat_switcher.combat_queue, call);
    return true;
}

funcall = function(call) {
    var args = call.args;

    switch (array_length(args)) {
        case 0: call.func(); break;
        case 1: call.func(args[0]); break;
        case 2: call.func(args[0], args[1]); break;
        case 3: call.func(args[0], args[1], args[2]); break;
    }

    // release reserved energy AFTER execution
    if (variable_struct_exists(call, "cost")) {
        queued_energy_cost = max(0, queued_energy_cost - call.cost);
    }
}

// ================= BOSS LOGIC =================

check_boss_phase = function(_enemy) {
    if (!variable_struct_exists(_enemy, "is_boss")) return;
    if (!_enemy.is_boss) return;

    if (_enemy.phase == 1 && _enemy.hp <= _enemy.hp_total * 0.5) {
        _enemy.phase = 2;
        _enemy.enemy_atk += 2;
        _enemy.state = "idle";

        obj_combat_enemy.sprite_index = spr_phase2_idle;

        var popup = instance_create_layer(
            obj_combat_enemy.x,
            obj_combat_enemy.y - 30,
            "Instances",
            obj_damage_popup
        );

        popup.text = "PHASE 2!";
        popup.text_color = c_yellow;
    }
}

// ================= ACTIONS =================

player_recover = function(_defense, _mag) {
    var _data = obj_combat_player.data;

    if (_data.eng < 3) exit;
    if (_data.hp >= _data.hp_total) exit;

    var recover_amount = _defense * _mag;

    _data.hp = min(_data.hp + recover_amount, _data.hp_total);
    _data.eng = max(0, _data.eng - 3);
}

player_change_class = function(class_name) {
    global.player_class = class_name;

    switch (class_name) {
        case "adventurer":
            global.player_class_stats = {atk:2, def:2, mag:2};
            break;

        case "knight":
            global.player_class_stats = {atk:2, def:4, mag:2};
            break;

        case "rogue":
            global.player_class_stats = {atk:4, def:3, mag:1};
            break;

        case "wizard":
            global.player_class_stats = {atk:3, def:1, mag:4};
            break;
    }

    var player = instance_find(Obj_Player, 0);
    if (player != noone) {
        player.apply_class_change();
    }

    var combat = instance_find(obj_combat_player, 0);
    if (combat != noone) {
        combat.apply_class_change();
    }
}

charge = function() {
    if (!instance_exists(obj_combat_switcher)) exit;
    if (!instance_exists(obj_combat_player)) exit;

    var _data = obj_combat_player.data;
    var added_eng = 3 * _data.mag;

    if (ds_queue_empty(obj_combat_switcher.combat_queue)) {
        _data.eng = min(_data.eng + added_eng, _data.eng_total);

        enemy_turn = 1;
        alarm[0] = 30;
    }
}
// ================= TURN FLOW =================

empty_queue = function() {
    processing_queue = true;
    queue_delay = 0;

    obj_combat_player.data.eng = min(
        obj_combat_player.data.eng + obj_combat_player.data.mag,
        obj_combat_player.data.eng_total
    );
}

start_enemy_turn = function() {
    if (alarm[2] > 0) exit;

    enemy_turn = 1;

    if (!first_turn) {
        var _enemies = obj_combat_enemy.data;
        if (is_array(_enemies)) {
            for (var i = 0; i < array_length(_enemies); i++) {
                if (_enemies[i].hp > 0) {
                    _enemies[i].eng = min(
                        _enemies[i].eng + _enemies[i].mag,
                        _enemies[i].eng_total
                    );
                }
            }
        }
    } else {
        first_turn = false;
    }

    current_attacker_index = find_next_living_enemy(0);
    alarm[1] = 60;
}

// ================= END CHECK =================

check_for_end = function() {
    var _edata = obj_combat_enemy.data;

    if (!is_array(_edata)) {
        return (_edata.hp <= 0 || obj_combat_player.data.hp <= 0);
    }

    var all_dead = true;
    for (var i = 0; i < array_length(_edata); i++) {
        if (_edata[i].hp > 0) {
            all_dead = false;
            break;
        }
    }

    return (all_dead || obj_combat_player.data.hp <= 0);
}