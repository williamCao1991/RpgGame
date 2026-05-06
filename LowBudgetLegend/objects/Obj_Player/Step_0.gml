if (global.player_input_disabled) exit;

// Check if either pause or settings UI is active
var paused = layer_get_visible("PauseLayer2");
var in_settings = layer_get_visible("SettingLayer");
var tutorial = layer_get_visible("TutorialLayer");

// If either is active, freeze the player
if (paused || in_settings || tutorial) {
    exit;
}


//check if players has quest yet
if (room == rm_stage_2 && instance_exists(obj_quest) && obj_quest.ds_quest[# 1, quest.keys] == -1) {
              obj_quest.ds_quest[# 1, quest.keys] =0;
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

if( current_talking= true){
              //to help STOP the npc
            _hor = 0;
            _ver =0;   
}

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

// Random encounter logic (only increases while moving, never triggers in boss room)
if (_hor != 0 || _ver != 0) {
    encounter_timer++;
    if (encounter_timer > 60000) {
        encounter_timer = 0;
        if (room != rm_stage_4 && random(1) < 0.05) {
            if (instance_exists(obj_combat_switcher)) {
                // Switcher already exists (persistent), just rebuild for this room
                obj_combat_switcher.build_encounter(room);
            } else {
                var _switcher = instance_create_depth(0, 0, 0, obj_combat_switcher);
                _switcher.build_encounter(room);
                _switcher.player_data = self;
            }

            global.return_x         = x;
            global.return_y         = y;
            global.return_hp        = hp;
            global.return_hp_total  = hp_total;
            global.return_eng       = eng;
            global.return_eng_total = eng_total;
            global.return_room      = room;
            global.combat_origin_room = room;

            room_goto(rm_combat_1);
        }
    }
}


// NPC Interaction step
/* this can be copied into the main player obj once the player is done being configured */

if (!instance_exists(obj_textbox)) {
    current_talking = false;
}

if (keyboard_check_pressed(ord("E"))) {
    if (current_talking == false) {
              var _radius = 32; // Adjust this value for the size of your circle
              var npc_obj = collision_circle(x, y, _radius, obj_parent, false, true);
        if (npc_obj != noone) {
            with (npc_obj) { event_user(0);
              }
        }
             
    }
              
              
}
