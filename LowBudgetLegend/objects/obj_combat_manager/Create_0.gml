enemy_turn = 0;
damage_to_enemy = 0;
attack_vfx_sprite = -1;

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

check_for_end = function() {
    return (obj_combat_enemy.data.hp <= 0 || obj_combat_player.data.hp <= 0);
};