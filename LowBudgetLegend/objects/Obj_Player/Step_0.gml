var _hor = keyboard_check(ord ("D")) - keyboard_check(ord("A"));
var _ver = keyboard_check(ord ("S")) - keyboard_check(ord("W"));

var _left   = bbox_left - x;
var _right  = bbox_right - x;
var _top    = bbox_top - y;
var _bottom = bbox_bottom - y;

if (_hor != 0) {
    var _check_x = x + _hor * move_speed + (_hor > 0 ? _right : _left);
    var _hor_col = scr_tile_solid(tilemap_desert,   _check_x, y + _top)
                || scr_tile_solid(tilemap_desert,   _check_x, y + _bottom)
                || scr_tile_solid(tilemap_mushroom, _check_x, y + _top)
                || scr_tile_solid(tilemap_mushroom, _check_x, y + _bottom)
                || scr_tile_solid(tilemap_lava,     _check_x, y + _top)
                || scr_tile_solid(tilemap_lava,     _check_x, y + _bottom);
    if (!_hor_col) x += _hor * move_speed;
}

if (_ver != 0) {
    var _check_y = y + _ver * move_speed + (_ver > 0 ? _bottom : _top);
    var _ver_col = scr_tile_solid(tilemap_desert,   x + _left,  _check_y)
                || scr_tile_solid(tilemap_desert,   x + _right, _check_y)
                || scr_tile_solid(tilemap_mushroom, x + _left,  _check_y)
                || scr_tile_solid(tilemap_mushroom, x + _right, _check_y)
                || scr_tile_solid(tilemap_lava,     x + _left,  _check_y)
                || scr_tile_solid(tilemap_lava,     x + _right, _check_y);
    if (!_ver_col) y += _ver * move_speed;
}

if (_hor !=0 or _ver != 0)
{
	if (_ver > 0) sprite_index = spr_player_frontview;
	else if (_ver < 0) sprite_index = spr_player_rearview;
	else if (_hor > 0) sprite_index = spr_player_rightview;
	else if (_hor < 0) sprite_index = spr_player_leftview;
}
else
{
	if (sprite_index == spr_player_rightview) sprite_index = spr_player_right_idle
	else if (sprite_index == spr_player_leftview) sprite_index = spr_player_left_idle
	else if (sprite_index == spr_player_frontview) sprite_index = spr_player_front_idle
	else if (sprite_index == spr_player_rearview) sprite_index = spr_player_back_idle
}

encounter_timer++;

if (encounter_timer > 600000) { // wait 60 frames before allowing encounter
    encounter_timer = 0;
    
    if (random(1) < 0.2) { // 20% chance to encounter
        if(instance_exists(obj_combat_switcher)) exit;
            
        var _switcher = instance_create_depth(0,0,0,obj_combat_switcher);
        
        _switcher.player_data = self;
        _switcher.enemy_data = other;
        _switcher.original_room = room;
        
        if(room == Room1) // checks what room player is in and send to proper combat room
            room_goto(rm_combat_1);
        if(room == Room2) // checks what room player is in and send to proper combat room
            room_goto(rm_combat_1);
        if(room == Room3) // checks what room player is in and send to proper combat room
            room_goto(rm_combat_1);
        if(room == Room4) // checks what room player is in and send to proper combat room
            room_goto(rm_combat_1);
    }
}
