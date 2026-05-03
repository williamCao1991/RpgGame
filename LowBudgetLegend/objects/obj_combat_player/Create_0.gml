// Retrieves and stores the player's combat data from the combat switcher for use in this object
data = obj_combat_switcher.player_data;

apply_class_change = function() {
    var hp_percent = 1;

    if (data.hp_total > 0) {
        hp_percent = clamp(data.hp / data.hp_total, 0, 1);
    }

    atk = global.player_class_stats.atk;
    def = global.player_class_stats.def;
    agi = global.player_class_stats.agi;
    mag = global.player_class_stats.mag;

    data.hp_total = 10 + 10 * def;
    data.hp = round(data.hp_total * hp_percent);

    switch (global.player_class) {
        case "knight":
            sprite_index = spr_desert_knight;
            image_xscale = 0.08;
            image_yscale = 0.08;
            break;

        case "rogue":
            sprite_index = spr_mecharogue;
            image_xscale = 0.08;
            image_yscale = 0.08;
            break;

        case "wizard":
            sprite_index = spr_mushroomancer;
            image_xscale = 0.08;
            image_yscale = 0.08;
            break;

        default:
            sprite_index = spr_player_front_idle;
            image_xscale = 0.08;
            image_yscale = 0.08;
            break;
    }
};

apply_class_change();

depth = -100;