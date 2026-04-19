move_speed = 2;

class = ["adventurer", "knight", "wizard", "rogue"];

items = [];
achievements = [];

current_talking = false;
encounter_timer = 0;

// base stats from current class
atk = global.player_class_stats.atk;
def = global.player_class_stats.def;
agi = global.player_class_stats.agi;
mag = global.player_class_stats.mag;

hp_total = 10 + 10 * def;
hp = hp_total;
damage = 10 * atk;

eng = 10;
eng_total = eng;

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

// return from combat
if (variable_global_exists("return_room") && room == global.return_room) {
    if (variable_global_exists("return_x")) x = global.return_x;
    if (variable_global_exists("return_y")) y = global.return_y;
    if (variable_global_exists("return_hp")) hp = global.return_hp;
    if (variable_global_exists("return_hp_total")) hp_total = global.return_hp_total;
    if (variable_global_exists("return_eng")) eng = global.return_eng;
    if (variable_global_exists("return_eng_total")) eng_total = global.return_eng_total;
}

// loading from save
if (global.is_loading_game) {
    if (!is_undefined(global.load_x) && !is_undefined(global.load_y)) {
        x = global.load_x;
        y = global.load_y;
    }

    if (variable_global_exists("load_hp")) hp = global.load_hp;
    if (variable_global_exists("load_hp_total")) hp_total = global.load_hp_total;
    if (variable_global_exists("load_eng")) eng = global.load_eng;
    if (variable_global_exists("load_eng_total")) eng_total = global.load_eng_total;

    global.load_x = undefined;
    global.load_y = undefined;
    global.is_loading_game = false;
}