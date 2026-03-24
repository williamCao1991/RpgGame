// Applies stored damage to the enemy, then either ends combat or proceeds to the enemy's turn based on remaining HP
obj_combat_enemy.data.hp -= damage_to_enemy;

if(check_for_end()) {
    alarm[2] = 60;
} else {
    alarm[1] = 60;
}