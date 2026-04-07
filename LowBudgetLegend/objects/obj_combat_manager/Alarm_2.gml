// Resets player energy the returns the game to the room where combat was initiated
obj_combat_player.data.eng = obj_combat_player.data.eng_total;
room_goto(obj_combat_switcher.original_room);