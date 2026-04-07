function scr_save_game()
{
    var _map = ds_map_create();
    var _player = instance_find(Obj_Player, 0);

    // Save achievements
    
    // Add our achievement array to the map
    // We turn the array into a string so it saves easily
	ds_map_add(_saveFile, "rm_stage_1", json_stringify(rm_stage_1));
    ds_map_add(_map, "achievements", json_stringify(global.achievements_unlocked));

    // Save current room
    ds_map_add(_map, "saved_room", room_get_name(room));

    // Save player position if player exists
    if (_player != noone)
    {
        ds_map_add(_map, "player_x", _player.x);
        ds_map_add(_map, "player_y", _player.y);
    }

    var _file = file_text_open_write("save_data.json");
    file_text_write_string(_file, json_encode(_map));
    file_text_close(_file);

    ds_map_destroy(_map);

    global.saveMessage = "Progress Saved!";
    global.saveMessageTimer = speed * 5.0; // 5 seconds
}


function scr_load_game() {
    if (file_exists("save_data.json")) {
        var _file = file_text_open_read("save_data.json");
        var _json = file_text_read_string(_file);
        file_text_close(_file);
        
        var _map = json_decode(_json);
        
        // Pull the data back out and turn the string back into an array
        if (ds_map_exists(_map, "achievements")) {
            global.achievements_unlocked = json_parse(_map[? "achievements"]);
        }
        
        ds_map_destroy(_map);
    }

    var _file = file_text_open_read("save_data.json");
    var _json = file_text_read_string(_file);
    file_text_close(_file);

    var _map = json_decode(_json);

    if (ds_map_exists(_map, "achievements"))
    {
        global.achievements_unlocked = json_parse(_map[? "achievements"]);
    }

    if (ds_map_exists(_map, "player_x") && ds_map_exists(_map, "player_y"))
    {
        global.load_x = _map[? "player_x"];
        global.load_y = _map[? "player_y"];
    }
    else
    {
        global.load_x = undefined;
        global.load_y = undefined;
    }

    global.is_loading_game = true;
    global.has_saved = true;

    var _room_name = _map[? "saved_room"];
    var _room_index = asset_get_index(_room_name);

    ds_map_destroy(_map);

    if (_room_index != -1)
    {
        room_goto(_room_index);
        return true;
    }

    return false;
}