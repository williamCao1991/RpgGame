obj_combat_enemy.data.hp -= damage_to_enemy;

if(check_for_end()) {
    alarm[2] = 60;
} else {
    alarm[1] = 60;
}