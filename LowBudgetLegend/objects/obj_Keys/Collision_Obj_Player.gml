// Mark this specific key as permanently collected
if      (object_index == obj_boss_key_1) global.npc_data.key_1 = true;
else if (object_index == obj_boss_key_2) global.npc_data.key_2 = true;
else if (object_index == obj_boss_key_3) global.npc_data.key_3 = true;

global.boss_unlock = min(global.boss_unlock + 1, 3);

var popup = instance_create_layer(x, y - 16, "Instances", obj_pickup_popup);
popup.text = "KEYS " + string(global.boss_unlock) + "/3";
popup.text_color = c_yellow;

// Achievement ID 1: Unlocks when player first picks up any key
scr_unlock_achievement(1);

if (global.boss_unlock >= 3) {
    var unlock_popup = instance_create_layer(x, y - 32, "Instances", obj_pickup_popup);
    unlock_popup.text = "BOSS DOOR UNLOCKED!";
    unlock_popup.text_color = c_lime;
}

instance_destroy();