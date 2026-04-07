if (layer_get_visible("popup_SaveCheck")) exit;

layer_set_visible("SettingLayer", true);

with (obj_button_newgame) enabled = false;
with (obj_button_load) enabled = false;
with (obj_button_quit_game) enabled = false;
with (obj_button_achievements) enabled = false;