var _hor = keyboard_check(ord ("D")) - keyboard_check(ord("A"));
var _ver = keyboard_check(ord ("S")) - keyboard_check(ord("W"));


if (current_talking == false){
              
move_and_collide(_hor * move_speed, _ver * move_speed, tilemap_desert);}

encounter_timer++;

if (encounter_timer > 60) { // wait 60 frames before allowing encounter
    encounter_timer = 0;
    
    if (random(1) < 0.2) { // 20% chance to encounter
        if(instance_exists(obj_combat_switcher)) exit;
            
        var _switcher = instance_create_depth(0,0,0,obj_combat_switcher);
        
        _switcher.player_data = self;
        _switcher.enemy_data = other;
        _switcher.original_room = room;
        
        if(room == rm_stage_1) // checks what room player is in and send to proper combat room
            room_goto(rm_combat_1);
        if(room == rm_stage_2) // checks what room player is in and send to proper combat room
            room_goto(rm_combat_1);
        if(room == rm_stage_3) // checks what room player is in and send to proper combat room
            room_goto(rm_combat_1);
        if(room == rm_stage_3) // checks what room player is in and send to proper combat room
            room_goto(rm_combat_1);
    }
}
move_and_collide(_hor * move_speed, _ver * move_speed, tilemap_mushroom);
move_and_collide(_hor * move_speed, _ver * move_speed, tilemap_lava);


//Npc Interactoin step
/* this can be copied into the main player obj once the player is done being configured */

if (keyboard_check_pressed(vk_space)){
              if (current_talking == false){
              var npc_obj = instance_place(x,y-1,obj_npc);
              if (npc_obj != noone){
                            current_text = npc_obj.Dialogue_Interaction;
                            current_talking = true;
                            
              }
              }
              else{current_talking = false;}
              
}
