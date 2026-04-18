enum quest{
              keys,
              Loot,
              Rogue
              
              
}
global.quest_array = [
              ["Find All the Keys",-1,["Find Desert Key","Find Mushroom Key","Find Ruin Key","Now Its Time to fight the final enemy"]],
              ["Rare Loot?",-1,["Find the Golden Scar","HAH"]],
              ["Unlock The Rogue Class",-1,["Find The First Part","Find the Second Part","Find the Final Part"]]
              
              
              
              
              
              
              
];


ds_quest =create_ds_grid_from_array(global.quest_array);
ds_quest_number = ds_grid_height(ds_quest);
jumpscare_active = false;
jumpscare_timer = 0;
