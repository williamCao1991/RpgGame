// Check if either pause or settings UI is active
var paused = layer_get_visible("PauseLayer2");
var in_settings = layer_get_visible("SettingLayer");

// If either is active, freeze the player
if (paused || in_settings ) {
    exit;
}

if (global.door_cooldown > 0) {
    global.door_cooldown -= 1;

    if (global.door_cooldown <= 0) {
        global.door_cooldown = 0;
        global.spawn_from_door = false;
    }
}

var _hor = keyboard_check(ord("D")) - keyboard_check(ord("A"));
var _ver = keyboard_check(ord("S")) - keyboard_check(ord("W"));


// Movement and collision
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

// Animation
if (_hor != 0 or _ver != 0) {
    if (_ver > 0)      sprite_index = spr_player_front_view;
    else if (_ver < 0) sprite_index = spr_player_rear_view;
    else if (_hor > 0) sprite_index = spr_player_right_view;
    else if (_hor < 0) sprite_index = spr_player_left_view;
} else {
    if      (sprite_index == spr_player_right_view) sprite_index = spr_player_right_idle;
    else if (sprite_index == spr_player_left_view)  sprite_index = spr_player_left_idle;
    else if (sprite_index == spr_player_front_view) sprite_index = spr_player_front_idle;
    else if (sprite_index == spr_player_rear_view)  sprite_index = spr_player_back_idle;
}

// Random encounter logic (only increases while moving)
if (_hor != 0 || _ver != 0) {
    encounter_timer++;
    if (encounter_timer > 60) {
        encounter_timer = 0;
        if (random(1) < 0.05) {
            if (!instance_exists(obj_combat_switcher)) {
                var _switcher = instance_create_depth(0, 0, 0, obj_combat_switcher);
                _switcher.player_data = self;
                _switcher.enemy_data = {
                    hp: Obj_Enemy.hp,
                    hp_total: Obj_Enemy.hp_total,
                    enemy_atk: Obj_Enemy.enemy_atk,
                };
                _switcher.original_room = room;
                global.return_x = x;
                global.return_y = y;
                global.return_hp = hp;
                global.return_hp_total = hp_total;
                global.return_eng = eng;
                global.return_eng_total = eng_total;
                global.return_room = room;
                room_goto(rm_combat_1);
            }
        }
    }
}


//Npc Interactoin step
/* this can be copied into the main player obj once the player is done being configured */

if (!instance_exists(obj_textbox)) {

    current_talking = false;
}
if (keyboard_check_pressed(ord("E"))){
              var npc_obj = 0;
              var npc_obj2 = 0;
               
              
              if (current_talking == false){
                            if (room == rm_stage_1){
                            npc_obj = instance_place(x,y-1,obj_npc);
                                          }
                            if (room == rm_stage_2){}
                            if (room == rm_stage_3){}
                            if (room == rm_stage_4){}
                            
              if (npc_obj != noone || npc_obj2 != noone){
                            
                            
                            with(npc_obj){event_user(0);
                                          }
              }
                            }
         
}
 
