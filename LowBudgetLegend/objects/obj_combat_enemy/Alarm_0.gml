// Set background frame now that switcher is guaranteed to be ready
var _bg_layer = layer_get_id("Background");
if (_bg_layer != -1) {
    var _bg = layer_background_get_index(_bg_layer);
    if (_bg != -1) {
        show_debug_message("combat_bg_frame = " + string(obj_combat_switcher.combat_bg_frame));
        layer_background_imagespeed(_bg, 0);
        layer_background_imageindex(_bg, obj_combat_switcher.combat_bg_frame);
    }
}