if (!enabled) exit;

event_inherited();


if (file_exists("save_data.json") == 0)
{
	script_execute(Save_conditional);
}
else
{
	room_goto(rm_stage_1);
}