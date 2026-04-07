// Only place player at saved position if loading a save
if (global.is_loading_game)
{
    if (!is_undefined(global.load_x) && !is_undefined(global.load_y))
    {
        x = global.load_x;
        y = global.load_y;
    }

    global.load_x = undefined;
    global.load_y = undefined;
    global.is_loading_game = false;
}
move_speed = 2;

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
