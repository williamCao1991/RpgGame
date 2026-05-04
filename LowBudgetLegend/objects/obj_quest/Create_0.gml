if (instance_number(obj_quest) > 1) {
    instance_destroy();
    exit;
}

enum quest{
              keys,
              Loot,
              Rogue,
              daughter
              
              
}
var quest_array = [
              ["Find All the Keys",-1,["Find Desert Key","Find Mushroom Key","Find Ruin Key","Now Its Time to fight the final enemy,Calamity Defeated"]
              ,"Find all the keys to have the Requirements to Defeat the Scorn Of This World"],
              ["Rare Loot?",-1,["Find the Golden Scar","RETURN THE GLORIOUS LOOT"],"A Mythical weapon that is foretold in rumors"],
              ["Unlock The Rogue Class",-1,["Find The First Part","Find the Second Part","Find the Final Part"],"Find the three sacred gear to save the one true light"]
              ,["Save Chester Daughter",-1,["Find the Entrance to the Alleyway"],"Seek through the city. Find Chester Daughter...She shoud be here"]
              
              
              
              
              
              
];


ds_quest =create_ds_grid_from_array(quest_array);
ds_quest_number = ds_grid_height(ds_quest);
jumpscare_active = false;
jumpscare_timer = 0;
global.npc_data.caseop3 =  false;