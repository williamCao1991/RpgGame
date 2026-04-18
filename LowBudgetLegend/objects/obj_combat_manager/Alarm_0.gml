var _target_idx = obj_combat_enemy.target_index;
var _enemy      = obj_combat_enemy.data[_target_idx];
var _pos        = obj_combat_enemy.enemy_positions[_target_idx];

// Applies stored damage to the enemy, then either ends combat or proceeds to the enemy's turn based on remaining HP
var dealt_damage = damage_to_enemy;
_enemy.hp -= dealt_damage;
damage_to_enemy = 0;

var dmg_popup = instance_create_layer(obj_combat_enemy.x + 30, obj_combat_enemy.y + 10, "Instances", obj_damage_popup);
dmg_popup.text = string(floor(dealt_damage));
dmg_popup.text_color = c_red;

var _spr = obj_combat_enemy.enemy_sprites[_target_idx];
var cx   = (sprite_get_bbox_left(_spr) + sprite_get_bbox_right(_spr)) * 0.5;
var cy   = (sprite_get_bbox_top(_spr)  + sprite_get_bbox_bottom(_spr)) * 0.5;
var fx_x = _pos.ex + (cx - sprite_get_xoffset(_spr));
var fx_y = _pos.ey + (cy - sprite_get_yoffset(_spr));
var fx = instance_create_layer(fx_x, fx_y, "Instances", obj_attack_vfx);



// optional class-based tweaks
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

if (_enemy.hp <= 0) {
    var _next = find_next_living_enemy(0);
    if (_next != -1) obj_combat_enemy.target_index = _next;
}

if (check_for_end()) {
    alarm[2] = 60;
} else {
    start_enemy_turn();
}