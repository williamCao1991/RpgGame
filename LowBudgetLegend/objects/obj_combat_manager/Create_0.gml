enemy_turn = 0;
damage_to_enemy = 0;
attack_vfx_sprite = -1;
current_attacker_index = 0;
first_turn = true;

// Handles the player attacking: stores damage, switches to enemy turn, and starts a delay using an alarm
player_attack = function(_damage) {
    damage_to_enemy = _damage;
    enemy_turn = 1;

    switch (global.player_class) {
        case "knight":
            attack_vfx_sprite = -1;
            break;

        case "rogue":
            attack_vfx_sprite = -1;
            break;

        case "wizard":
            attack_vfx_sprite = -1;
            break;

        default:
            attack_vfx_sprite = -1;
            break;
    }

    alarm[0] = 40;
};

player_change_class = function(class_name) {
    global.player_class = class_name;

    switch (class_name) {
        case "adventurer":
            global.player_class_stats = {atk:2, def:2, agi:2, mag:2};
            break;

        case "knight":
            global.player_class_stats = {atk:3, def:5, agi:2, mag:2};
            break;

        case "rogue":
            global.player_class_stats = {atk:3, def:3, agi:5, mag:1};
            break;

        case "wizard":
            global.player_class_stats = {atk:5, def:1, agi:1, mag:5};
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
};

// Handles the player recovering: stores hp recover, switches to enemy turn, & starts delay
player_recover = function(_defense, _mag) {
    var _data = obj_combat_player.data;

    if (_data.eng < 3) exit;
    if (_data.hp >= _data.hp_total) exit;

    recover_amount = _defense * _mag;
    _data.hp = min(_data.hp + recover_amount, _data.hp_total);
    _data.eng -= 3;

    enemy_turn = 1;
    alarm[0] = 40;
}

start_enemy_turn = function() {
    enemy_turn = 1;

    if (!first_turn) {
        var _enemies = obj_combat_enemy.data;
        for (var _i = 0; _i < array_length(_enemies); _i++) {
            if (_enemies[_i].hp > 0) _enemies[_i].eng = min(_enemies[_i].eng + _enemies[_i].mag, _enemies[_i].eng_total);
        }
    } else {
        first_turn = false;
    }

    current_attacker_index = find_next_living_enemy(0);
    alarm[1] = 60;
};