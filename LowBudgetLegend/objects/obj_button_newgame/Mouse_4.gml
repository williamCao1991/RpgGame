/// @DnDAction : YoYo Games.Instances.Inherit_Event
/// @DnDVersion : 1
/// @DnDHash : 41C88BA9
event_inherited();

/// @DnDAction : YoYo Games.Common.If_Variable
/// @DnDVersion : 1
/// @DnDHash : 130AF726
/// @DnDArgument : "var" "file_exists("save_data.json")"
if(file_exists("save_data.json") == 0)
{
	/// @DnDAction : YoYo Games.Common.Execute_Script
	/// @DnDVersion : 1.1
	/// @DnDHash : 3268FBE5
	/// @DnDParent : 130AF726
	/// @DnDArgument : "script" "Save_conditional"
	/// @DnDSaveInfo : "script" "Save_conditional"
	script_execute(Save_conditional);
}

/// @DnDAction : YoYo Games.Common.Else
/// @DnDVersion : 1
/// @DnDHash : 624A5FDB
else
{
	/// @DnDAction : YoYo Games.Rooms.Go_To_Room
	/// @DnDVersion : 1
	/// @DnDHash : 53D9741A
	/// @DnDParent : 624A5FDB
	/// @DnDArgument : "room" "rm_stage_1"
	/// @DnDSaveInfo : "room" "rm_stage_1"
	room_goto(rm_stage_1);
}