enemy_turn = 0;
damage_to_enemy = 0;
enemy_data = [];
combat_bg_frame = 0;
original_room = rm_stage_1;

// Handles the player attacking: stores damage, switches to enemy turn, and starts a delay using an alarm
player_attack = function (_damage){
    damage_to_enemy=_damage;
    enemy_turn=1;
    alarm[0] = 40;
}

// Handles the player recovering: stores hp recover, switches to enemy turn, & starts delay
player_recover = function(_defense, _mag) {
	var _data = obj_combat_player.data;
	
	// Check if player has enough energy for use and not at max hp, if not let user choose again.
	if (_data.eng < 3) exit;
	if (_data.hp >= data.hp_total) exit;
	
	recover_amount = _defense * _mag; // Calc hp to recover
	_data.hp = min(_data.hp + recover_amount, _data.hp_total); // If recovered hp > max, cap at max hp.
	_data.eng -= 3; // After recover, depelete eng by 3.
	
	enemy_turn = 1;
	alarm[0] = 40;
}

// combat is triggered, not just on first creation
build_encounter = function(_room) {
    original_room = _room;
	global.combat_origin_room = _room;

    var _stage_data = scr_enemy_pools(_room);
    var _pool       = _stage_data.pool;
    combat_bg_frame = _stage_data.bg_frame;

    var _roll = random(1);
    var _count;
    if      (_roll < 0.15) _count = 1;
    else if (_roll < 0.55) _count = 2;
    else if (_roll < 0.85) _count = 3;
    else                   _count = 4;

    enemy_data = [];
    for (var _i = 0; _i < _count; _i++) {
        var _t        = _pool[irandom(array_length(_pool) - 1)];
        var _hp_total = 10 + 10 * _t.def;
        array_push(enemy_data, {
            name:     _t.name,
            hp:       _hp_total,
            hp_total: _hp_total,
            atk:      _t.atk,
            def:      _t.def,
            agi:      _t.agi,
            mag:      _t.mag,
            eng:      0,
			eng_total: _t.mag * 3,
            sprite:   _t.sprite,
        });
    }
};