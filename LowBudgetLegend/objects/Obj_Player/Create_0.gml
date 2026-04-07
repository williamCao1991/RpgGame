move_speed=2;

//tilemap_desert = layer_tilemap_get_id("Desert_Tiles_Col")
//tilemap_mushroom = layer_tilemap_get_id("Mushroom_Tiles_Col ")
//tilemap_lava = layer_tilemap_get_id("Lava_Tiles_Col ")
//tilemap_void = layer_tilemap_get_id("Void_Tiles_Col")

class = ["adventurer", "knight", "wizard", "rogue"];

items = [];
achievements = [];

current_talking = false;

encounter_timer = 0;


atk = global.player_class_stats.atk;
def = global.player_class_stats.def;
agi = global.player_class_stats.agi;
mag = global.player_class_stats.mag;

hp = 10 + 10*def;
hp_total = 10 + 10*def;
damage = 10*atk;

apply_class_change = function() {
    var hp_percent = 1;

    if (hp_total > 0) {
        hp_percent = clamp(hp / hp_total, 0, 1);
    }

    atk = global.player_class_stats.atk;
    def = global.player_class_stats.def;
    agi = global.player_class_stats.agi;
    mag = global.player_class_stats.mag;

    hp_total = 10 + 10 * def;
    hp = round(hp_total * hp_percent);

    damage = 10 * atk;
};

apply_class_change();

eng = 10; // Set to 10 for now. If we need to change for better class implementation, do so.
eng_total = eng;
