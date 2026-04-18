enemy_turn = 0;
damage_to_enemy = 0;
//queue creation
combat_queue = ds_queue_create();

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