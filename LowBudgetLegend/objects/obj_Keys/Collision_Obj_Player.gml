global.boss_unlock = min(global.boss_unlock + 1, 3);

var popup = instance_create_layer(x, y - 16, "Instances", obj_pickup_popup);
popup.text = "KEYS " + string(global.boss_unlock) + "/3";
popup.text_color = c_yellow;

if (global.boss_unlock >= 3) {
    var unlock_popup = instance_create_layer(x, y - 32, "Instances", obj_pickup_popup);
    unlock_popup.text = "BOSS DOOR UNLOCKED!";
    unlock_popup.text_color = c_lime;
}

instance_destroy();