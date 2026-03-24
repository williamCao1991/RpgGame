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

encounter_timer++;

if (encounter_timer > 60) { // wait 60 frames before allowing encounter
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
move_and_collide(_hor * move_speed, _ver * move_speed, tilemap_mushroom);
move_and_collide(_hor * move_speed, _ver * move_speed, tilemap_lava);
