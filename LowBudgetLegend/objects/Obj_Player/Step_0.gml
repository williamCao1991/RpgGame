var _hor = keyboard_check(ord("D")) - keyboard_check(ord("A"));
var _ver = keyboard_check(ord("S")) - keyboard_check(ord("W"));

if (_hor != 0) {
    if (!place_meeting(x + _hor * move_speed, y, obj_col_parent)) {
        x += _hor * move_speed;
    }
}

if (_ver != 0) {
    if (!place_meeting(x, y + _ver * move_speed, obj_col_parent)) {
        y += _ver * move_speed;
    }
}

encounter_timer++;
if (encounter_timer > 60) {
    encounter_timer = 0;
    if (random(1) < 0.2) {
        if (instance_exists(obj_combat_switcher)) exit;
        var _switcher = instance_create_depth(0, 0, 0, obj_combat_switcher);
        _switcher.player_data = self;
        _switcher.enemy_data = other;
        _switcher.original_room = room;
        if (room == Room1) room_goto(rm_combat_1);
        if (room == Room2) room_goto(rm_combat_1);
        if (room == Room3) room_goto(rm_combat_1);
        if (room == Room4) room_goto(rm_combat_1);
    }
}

if (_hor != 0 or _ver != 0) {
    if (_ver > 0)      sprite_index = spr_player_frontview;
    else if (_ver < 0) sprite_index = spr_player_rearview;
    else if (_hor > 0) sprite_index = spr_player_rightview;
    else if (_hor < 0) sprite_index = spr_player_leftview;
} else {
    if      (sprite_index == spr_player_rightview) sprite_index = spr_player_right_idle;
    else if (sprite_index == spr_player_leftview)  sprite_index = spr_player_left_idle;
    else if (sprite_index == spr_player_frontview) sprite_index = spr_player_front_idle;
    else if (sprite_index == spr_player_rearview)  sprite_index = spr_player_back_idle;
}