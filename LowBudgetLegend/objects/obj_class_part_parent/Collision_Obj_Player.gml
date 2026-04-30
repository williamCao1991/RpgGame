// mark this part as collected
var key = part_class + "_" + string(part_id);

if (!global.class_parts[? key]) {
    global.class_parts[? key] = true;
}

var count = global.class_parts[? part_class + "_1"] + global.class_parts[? part_class + "_2"] + global.class_parts[? part_class + "_3"];

var popup = instance_create_layer(x, y - 16, "Instances", obj_pickup_popup);
popup.text = string_upper(part_class) + " " + string(count) + "/3";
popup.text_color = c_yellow;

// check unlock
if (part_class == "knight") {
    if (global.class_parts[? "knight_1"] && global.class_parts[? "knight_2"] && global.class_parts[? "knight_3"]) {
        global.class_unlocked.knight = true;

        var unlock_popup = instance_create_layer(x, y - 32, "Instances", obj_pickup_popup);
        unlock_popup.text = "KNIGHT UNLOCKED!";
        unlock_popup.text_color = c_lime;
    }
}

if (part_class == "rogue") {
    if (global.class_parts[? "rogue_1"] && global.class_parts[? "rogue_2"] && global.class_parts[? "rogue_3"]) {
        global.class_unlocked.rogue = true;

        var unlock_popup = instance_create_layer(x, y - 32, "Instances", obj_pickup_popup);
        unlock_popup.text = "ROGUE UNLOCKED!";
        unlock_popup.text_color = c_lime;
    }
}

if (part_class == "wizard") {
    if (global.class_parts[? "wizard_1"] && global.class_parts[? "wizard_2"] && global.class_parts[? "wizard_3"]) {
        global.class_unlocked.wizard = true;
		scr_unlock_achievement(3); // Achievement ID 3: Unlocks when the player gets all parts to wizard and the class unlocks

        var unlock_popup = instance_create_layer(x, y - 32, "Instances", obj_pickup_popup);
        unlock_popup.text = "WIZARD UNLOCKED!";
        unlock_popup.text_color = c_lime;
    }
}

// destroy pickup
instance_destroy();