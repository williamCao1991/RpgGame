var player = instance_find(Obj_Player, 0);
if (player != noone) {
    atk = player.atk;
    def = player.def;
    agi = player.agi;
    mag = player.mag;
}
sync_stats_from_player = function() {
    var player = instance_find(Obj_Player, 0);
    if (player != noone) {
        atk = player.atk;
        def = player.def;
        agi = player.agi;
        mag = player.mag;
    } else {
        // fallback: use global stats
        atk = global.player_class_stats.atk;
        def = global.player_class_stats.def;
        agi = global.player_class_stats.agi;
        mag = global.player_class_stats.mag;
    }
    var combat = instance_find(obj_combat_player, 0);
    if (combat != noone) {
         // Update max HP based on class stats (for example using defense)
         combat.data.hp_total = 10 + global.player_class_stats.def * 5;
     
         // Keep current HP the same, but clamp it to the new max just in case
         if (combat.data.hp > combat.data.hp_total) {
             combat.data.hp = combat.data.hp_total;
         }
    }
        
};