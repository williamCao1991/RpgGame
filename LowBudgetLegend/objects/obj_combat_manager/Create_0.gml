//initialize turn, damage, sprite, and queue delay
enemy_turn = 0;
damage_to_enemy = 0;
attack_vfx_sprite = -1;

processing_queue = false;
queue_delay = 0;
queue_delay_max = 10;

// Handles the player attacking: stores damage, switches to enemy turn, and starts a delay using an alarm
player_attack = function(_damage) {
    if obj_combat_player.data.eng > 1 {
        damage_to_enemy += _damage;
        obj_combat_player.data.eng -= 1;    
    }
    

    switch (global.player_class) {
        case "knight":
            attack_vfx_sprite = -1;
            break;

        case "rogue":
            attack_vfx_sprite = -1;
            break;

        case "wizard":
            attack_vfx_sprite = -1;
            break;

        default:
            attack_vfx_sprite = -1;
            break;
    }

    
};

player_change_class = function(class_name) {
    global.player_class = class_name;

    switch (class_name) {
        case "adventurer":
            global.player_class_stats = {atk:2, def:2, agi:2, mag:2};
            break;

        case "knight":
            global.player_class_stats = {atk:2, def:5, agi:2, mag:3};
            break;

        case "rogue":
            global.player_class_stats = {atk:3, def:3, agi:5, mag:1};
            break;

        case "wizard":
            global.player_class_stats = {atk:5, def:1, agi:1, mag:5};
            break;
    }

    var player = instance_find(Obj_Player, 0);
    if (player != noone) {
        player.apply_class_change();
    }

    var combat = instance_find(obj_combat_player, 0);
    if (combat != noone) {
        combat.apply_class_change();
    }
};

// Handles the player recovering: stores hp recover, switches to enemy turn, & starts delay
player_recover = function(_defense, _mag) {
    var _data = obj_combat_player.data;

    if (_data.eng < 3) exit;
    if (_data.hp >= _data.hp_total) exit;

    recover_amount = _defense * _mag;
    _data.hp = min(_data.hp + recover_amount, _data.hp_total);
    _data.eng -= 3;

    
}

//handles the player choosing charge. can only charge if queue is empty
charge = function() {
    _data = obj_combat_player.data;
    added_eng = 3* obj_combat_player.data.mag;
    if (ds_queue_empty(obj_combat_switcher.combat_queue)) {
        if ((_data.eng + added_eng)>_data.eng_total) {
            _data.eng = _data.eng_total;
        } else {
            _data.eng += added_eng;
        }
        enemy_turn = 1;
        alarm[0] = 30;
    } else {
        exit;
    }
}

//creates the ability to call a function from the queue
funcall = function (call) {
    var args = call.args;
    
    switch (array_length(args)) {
        case 0: call.func(); break;
        case 1: call.func(args[0]); break;
        case 2: call.func(args[0], args[1]); break;
        case 3: call.func(args[0], args[1], args[2]); break;
    }
}

//gives the queue the ability to store functions
enqueue_combat = function(_func, _args, _display) {
    var call = {
        func: _func,
        args: _args,
        display: _display
    }
    
    ds_queue_enqueue(obj_combat_switcher.combat_queue, call);
    
}

//dequeues and calls each action in the queue
empty_queue = function () {
    processing_queue = true;
    queue_delay = 0; 
    if ((obj_combat_player.data.eng+ obj_combat_player.data.mag) > obj_combat_player.data.eng_total){
        exit;
    }else{
        obj_combat_player.data.eng += obj_combat_player.data.mag;
    }
}
// Checks if combat should end by seeing if either the player or enemy has 0 or less HP
check_for_end = function () {
    return (obj_combat_enemy.data.hp <= 0 || obj_combat_player.data.hp <= 0)
}
