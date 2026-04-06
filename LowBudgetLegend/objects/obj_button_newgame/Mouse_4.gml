if (!enabled) exit;

event_inherited();


if (file_exists("save_data.json") == 0)
{
	layer_set_visible("Popup_SaveCheck",true);
}
else
{
	room_goto(rm_stage_1);
}