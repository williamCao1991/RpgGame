// Applies stored damage to the enemy, then either ends combat or proceeds to the enemy's turn based on remaining HP
obj_combat_enemy.data.hp -= damage_to_enemy;
damage_to_enemy = 0;  //reset to 0 so attack won't be applied again in next round of combat

if(check_for_end()) {
    alarm[2] = 60;
} else {
    alarm[1] = 60;
}