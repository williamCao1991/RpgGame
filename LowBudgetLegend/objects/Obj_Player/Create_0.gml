// Only move the player if a real saved position exists
if (variable_global_exists("load_x") && variable_global_exists("load_y"))
{
    if (!is_undefined(global.load_x) && !is_undefined(global.load_y))
    {
        x = global.load_x;
        y = global.load_y;

        // Clear so it doesn't keep overriding
        global.load_x = undefined;
        global.load_y = undefined;
    }
}

move_speed = 2;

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