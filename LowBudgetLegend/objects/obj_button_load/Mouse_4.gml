if (layer_get_visible("popup_SaveCheck")) exit;

if (!enabled) exit;
event_inherited();

scr_load_game();