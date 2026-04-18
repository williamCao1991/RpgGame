// Applies stored damage to the enemy, then either ends combat or proceeds to the enemy's turn based on remaining HP
var dealt_damage = damage_to_enemy;
obj_combat_enemy.data.hp -= dealt_damage;
damage_to_enemy = 0;

var dmg_popup = instance_create_layer(obj_combat_enemy.x + 30, obj_combat_enemy.y + 10, "Instances", obj_damage_popup);
dmg_popup.text = string(floor(dealt_damage));
dmg_popup.text_color = c_red;

if (obj_combat_enemy.data.is_boss) {
    var _edata = obj_combat_enemy.data;

    if (_edata.phase == 1 && _edata.hp <= _edata.hp_total * 0.5) {
        _edata.phase = 2;
        _edata.enemy_atk += 2;
        _edata.state = "idle";

        obj_combat_enemy.sprite_index = spr_phase2_idle;

        var phase_popup = instance_create_layer(obj_combat_enemy.x, obj_combat_enemy.y - 30, "Instances", obj_damage_popup);
        phase_popup.text = "PHASE 2!";
        phase_popup.text_color = c_yellow;
    }
}


// spawn attack VFX on enemy
var ex = obj_combat_enemy.x;
var ey = obj_combat_enemy.y;

// calculate visual center of sprite
var cx = (sprite_get_bbox_left(obj_combat_enemy.sprite_index) + sprite_get_bbox_right(obj_combat_enemy.sprite_index)) * 0.5;
var cy = (sprite_get_bbox_top(obj_combat_enemy.sprite_index) + sprite_get_bbox_bottom(obj_combat_enemy.sprite_index)) * 0.5;

// adjust for origin + scale
var fx_x = ex + (cx - sprite_get_xoffset(obj_combat_enemy.sprite_index)) * obj_combat_enemy.image_xscale;
var fx_y = ey + (cy - sprite_get_yoffset(obj_combat_enemy.sprite_index)) * obj_combat_enemy.image_yscale;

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

// enemy flash/shake
with (obj_combat_enemy) {
    flash_timer = 4;
}

if(check_for_end()) {
    alarm[2] = 60;
} else {
    alarm[1] = 60;
}