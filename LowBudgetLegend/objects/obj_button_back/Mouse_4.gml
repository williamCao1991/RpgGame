
if (room_exists(global.previous_room))
{
    room_goto(global.previous_room);
}
else
{
    room_goto(rm_menu);
}