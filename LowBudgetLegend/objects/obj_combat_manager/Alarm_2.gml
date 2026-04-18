if (obj_combat_enemy.data.hp <= 0 && obj_combat_enemy.data.is_boss) {
    global.boss_defeated = true;
}

// Resets player hp/energy the returns the game to the room where combat was initiated
global.return_hp = obj_combat_player.data.hp;
global.return_hp_total = obj_combat_player.data.hp_total;
global.return_eng = obj_combat_player.data.eng;
global.return_eng_total = obj_combat_player.data.eng_total;
room_goto(obj_combat_switcher.original_room);