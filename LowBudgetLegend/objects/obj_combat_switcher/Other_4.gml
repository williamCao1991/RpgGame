// destroy the switcher after leaving combat rooms
if (room == rm_combat_1) {
    var _elements = layer_get_all_elements(layer_get_id("Background"));
    if (array_length(_elements) > 0) {
        var _bg = _elements[0];
        layer_background_speed(_bg, 0);
        layer_background_index(_bg, combat_bg_frame);
    }
} else if (room != rm_combat_4) {
    alarm[0] = 60;
}