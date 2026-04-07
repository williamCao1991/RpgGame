part_class = "wizard";
part_id = 2;

var key = part_class + "_" + string(part_id);

var key = part_class + "_" + string(part_id);

if (variable_global_exists("class_parts")) {
    if (global.class_parts[? key]) {
        instance_destroy();
        exit;
    }
}