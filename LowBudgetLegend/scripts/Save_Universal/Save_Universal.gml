function SaveNewGame() {
    var _saveFile = ds_map_create();

    // Write the room name so scr_load_game() can find it
    ds_map_add(_saveFile, "saved_room", room_get_name(rm_stage_1));
    ds_map_add(_saveFile, "player_class", "adventurer");  // or your default
    ds_map_add(_saveFile, "boss_unlock", 0);

    // Initialize achievements as all false
    var _ach = array_create(global.total_achievements, false);  // use however many you have
    ds_map_add(_saveFile, "achievements", json_stringify(_ach));

    // Class parts — initialize to false
    ds_map_add(_saveFile, "knight_1", false);
    ds_map_add(_saveFile, "knight_2", false);
    ds_map_add(_saveFile, "knight_3", false);
    ds_map_add(_saveFile, "rogue_1", false);
    ds_map_add(_saveFile, "rogue_2", false);
    ds_map_add(_saveFile, "rogue_3", false);
    ds_map_add(_saveFile, "wizard_1", false);
    ds_map_add(_saveFile, "wizard_2", false);
    ds_map_add(_saveFile, "wizard_3", false);

    ds_map_add(_saveFile, "key_1", false);
    ds_map_add(_saveFile, "key_2", false);
    ds_map_add(_saveFile, "key_3", false);

    ds_map_add(_saveFile, "knight_unlocked", false);
    ds_map_add(_saveFile, "rogue_unlocked", false);
    ds_map_add(_saveFile, "wizard_unlocked", false);

    var _file = file_text_open_write("save_data.json");
    file_text_write_string(_file, json_encode(_saveFile));
    file_text_close(_file);

    ds_map_destroy(_saveFile);
}