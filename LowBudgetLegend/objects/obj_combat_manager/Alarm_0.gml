var _target_idx = obj_combat_enemy.target_index;
var _data       = obj_combat_enemy.data;

// Resolve enemy reference — boss is a struct, normals are an array
var _enemy;
if (is_array(_data)) {
    _enemy = _data[_target_idx];
} else {
    _enemy = _data; // boss
}

var _pos = obj_combat_enemy.enemy_positions[_target_idx];

// Apply stored damage to the targeted enemy
var dealt_damage = damage_to_enemy;
_enemy.hp -= dealt_damage;
damage_to_enemy = 0;

var dmg_popup = instance_create_layer(obj_combat_enemy.x + 30, obj_combat_enemy.y + 10, "Instances", obj_damage_popup);
dmg_popup.text = string(floor(dealt_damage));
dmg_popup.text_color = c_red;

// Boss phase transition check
if (variable_struct_exists(_enemy, "is_boss") && _enemy.is_boss) {
    if (_enemy.phase == 1 && _enemy.hp <= _enemy.hp_total * 0.5) {
        _enemy.phase = 2;
        _enemy.enemy_atk += 2;
        _enemy.state = "idle";
        obj_combat_enemy.sprite_index = spr_phase2_idle;

        var phase_popup = instance_create_layer(obj_combat_enemy.x, obj_combat_enemy.y - 30, "Instances", obj_damage_popup);
        phase_popup.text = "PHASE 2!";
        phase_popup.text_color = c_yellow;
    }
}

// VFX — use actual instance position for boss, stored position for normal enemies
var _spr = obj_combat_enemy.enemy_sprites[_target_idx];
var cx   = (sprite_get_bbox_left(_spr) + sprite_get_bbox_right(_spr)) * 0.5;
var cy   = (sprite_get_bbox_top(_spr)  + sprite_get_bbox_bottom(_spr)) * 0.5;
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
    case "wizard":
        fx.image_xscale = 1.0;
        fx.image_yscale = 1.0;
        break;
}

obj_combat_enemy.flash_timers[_target_idx] = 4;

if (_enemy.hp <= 0 && is_array(_data)) {
    var _next = find_next_living_enemy(0);
    if (_next != -1) obj_combat_enemy.target_index = _next;
}

if (check_for_end()) {
    alarm[2] = 60;
} else {
    start_enemy_turn();
}