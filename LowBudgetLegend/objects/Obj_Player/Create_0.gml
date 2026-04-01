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

hp = 50;
hp_total = hp;
damage = 10;
def = 2;
mag = 2;
eng = 10; // Set to 10 for now. If we need to change for better class implementation, do so.
eng_total = eng;