move_speed=1;

//tilemap_desert = layer_tilemap_get_id("Desert_Tiles_Col")
//tilemap_mushroom = layer_tilemap_get_id("Mushroom_Tiles_Col ")
//tilemap_lava = layer_tilemap_get_id("Lava_Tiles_Col ")
//tilemap_void = layer_tilemap_get_id("Void_Tiles_Col")

class = ["adventurer", "knight", "wizard", "rogue"];

items = [];
achievements = [];

current_talking = false;

encounter_timer = 0;

atk = 2;
def = 2;
agi = 2;
mag = 2;
hp = 10 + 10*def;
hp_total = 10 + 10*def;
damage = 10;