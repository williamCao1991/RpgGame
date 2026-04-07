if (layer_get_visible("popup_SaveCheck")) exit;

global.previous_room = rm_menu;
room_goto(rm_achievements_page);


if (!enabled) exit;
event_inherited();
room_goto(rm_achievements_page);