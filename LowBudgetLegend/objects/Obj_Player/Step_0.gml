// Check if either pause or settings UI is active
var paused = layer_get_visible("PauseLayer2");
var in_settings = layer_get_visible("SettingLayer");

// If either is active, freeze the player
if (paused || in_settings) {
    exit;
}



var _hor = keyboard_check(ord("D")) - keyboard_check(ord("A"));
var _ver = keyboard_check(ord("S")) - keyboard_check(ord("W"));



move_and_collide(_hor * move_speed, _ver * move_speed, tilemap_desert);
move_and_collide(_hor * move_speed, _ver * move_speed, tilemap_mushroom);
move_and_collide(_hor * move_speed, _ver * move_speed, tilemap_lava);
move_and_collide(_hor * move_speed, _ver * move_speed, tilemap_void);


// Handles random encounters while the player is moving by using a timer and chance, then initializes combat and switches rooms
encounter_timer++;
if (_hor !=0 || _ver !=0) {
  if (encounter_timer > 60) { // wait 60 frames before allowing encounter
      encounter_timer = 0;
      
      if (random(1) < 0.05) { // 20% chance to encounter
          if(instance_exists(obj_combat_switcher)) exit;
              
          var _switcher = instance_create_depth(0,0,0,obj_combat_switcher);
          
          _switcher.player_data = self;
           _switcher.enemy_data = {
               hp: Obj_Enemy.hp,
               hp_total: Obj_Enemy.hp_total,
               enemy_atk: Obj_Enemy.enemy_atk,
           };
          _switcher.original_room = room;
          room_goto(rm_combat_1)
  
      }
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
                            with(npc_obj){event_user(0);}
              }
                            }
              else{current_talking = false;}
              
}
