function scr_save_game()
{
    var _map = ds_map_create();
    var _player = instance_find(Obj_Player, 0);

    ds_map_add(_map, "achievements", json_stringify(global.achievements_unlocked));
    ds_map_add(_map, "saved_room", room_get_name(room));
    ds_map_add(_map, "boss_unlock", global.boss_unlock);
    ds_map_add(_map, "player_class", global.player_class);

    // class parts
    ds_map_add(_map, "knight_1", global.class_parts[? "knight_1"]);
    ds_map_add(_map, "knight_2", global.class_parts[? "knight_2"]);
    ds_map_add(_map, "knight_3", global.class_parts[? "knight_3"]);
    ds_map_add(_map, "rogue_1",  global.class_parts[? "rogue_1"]);
    ds_map_add(_map, "rogue_2",  global.class_parts[? "rogue_2"]);
    ds_map_add(_map, "rogue_3",  global.class_parts[? "rogue_3"]);
    ds_map_add(_map, "wizard_1", global.class_parts[? "wizard_1"]);
    ds_map_add(_map, "wizard_2", global.class_parts[? "wizard_2"]);
    ds_map_add(_map, "wizard_3", global.class_parts[? "wizard_3"]);

    ds_map_add(_map, "key_1", global.npc_data.key_1);
    ds_map_add(_map, "key_2", global.npc_data.key_2);
    ds_map_add(_map, "key_3", global.npc_data.key_3);

    // unlocked classes
    ds_map_add(_map, "knight_unlocked", global.class_unlocked.knight);
    ds_map_add(_map, "rogue_unlocked",  global.class_unlocked.rogue);
    ds_map_add(_map, "wizard_unlocked", global.class_unlocked.wizard);

    if (_player != noone)
    {
        ds_map_add(_map, "player_x",         _player.x);
        ds_map_add(_map, "player_y",         _player.y);
        ds_map_add(_map, "player_hp",        _player.hp);
        ds_map_add(_map, "player_hp_total",  _player.hp_total);
        ds_map_add(_map, "player_eng",       _player.eng);
        ds_map_add(_map, "player_eng_total", _player.eng_total);
    }

    var _file = file_text_open_write("save_data.json");
    file_text_write_string(_file, json_encode(_map));
    file_text_close(_file);

    ds_map_destroy(_map);

    global.saveMessage      = "Progress Saved!";
    global.saveMessageTimer = game_get_speed(gamespeed_fps) * 5;
}

function scr_load_globals_only()
{
    if (!file_exists("save_data.json")) return false;

    var _file = file_text_open_read("save_data.json");
    var _json = file_text_read_string(_file);
    file_text_close(_file);

    var _map = json_decode(_json);

    if (ds_map_exists(_map, "achievements")) {
        global.achievements_unlocked = json_parse(_map[? "achievements"]);
    }
    if (ds_map_exists(_map, "boss_unlock"))  global.boss_unlock  = _map[? "boss_unlock"];
    if (ds_map_exists(_map, "player_class")) global.player_class = _map[? "player_class"];

    global.class_parts[? "knight_1"] = _map[? "knight_1"];
    global.class_parts[? "knight_2"] = _map[? "knight_2"];
    global.class_parts[? "knight_3"] = _map[? "knight_3"];
    global.class_parts[? "rogue_1"]  = _map[? "rogue_1"];
    global.class_parts[? "rogue_2"]  = _map[? "rogue_2"];
    global.class_parts[? "rogue_3"]  = _map[? "rogue_3"];
    global.class_parts[? "wizard_1"] = _map[? "wizard_1"];
    global.class_parts[? "wizard_2"] = _map[? "wizard_2"];
    global.class_parts[? "wizard_3"] = _map[? "wizard_3"];

    if (ds_map_exists(_map, "key_1")) global.npc_data.key_1 = _map[? "key_1"];
    if (ds_map_exists(_map, "key_2")) global.npc_data.key_2 = _map[? "key_2"];
    if (ds_map_exists(_map, "key_3")) global.npc_data.key_3 = _map[? "key_3"];

    global.class_unlocked.knight = _map[? "knight_unlocked"];
    global.class_unlocked.rogue  = _map[? "rogue_unlocked"];
    global.class_unlocked.wizard = _map[? "wizard_unlocked"];

    global.has_saved = true;

    ds_map_destroy(_map);
    return true;
}

function scr_load_game()
{
    if (!file_exists("save_data.json")) return false;

    var _file = file_text_open_read("save_data.json");
    var _json = file_text_read_string(_file);
    file_text_close(_file);

    var _map = json_decode(_json);

    // Load all globals first
    scr_load_globals_only();

    // Player position + stats
    if (ds_map_exists(_map, "player_x"))         global.load_x         = _map[? "player_x"];
    if (ds_map_exists(_map, "player_y"))         global.load_y         = _map[? "player_y"];
    if (ds_map_exists(_map, "player_hp"))        global.load_hp        = _map[? "player_hp"];
    if (ds_map_exists(_map, "player_hp_total"))  global.load_hp_total  = _map[? "player_hp_total"];
    if (ds_map_exists(_map, "player_eng"))       global.load_eng       = _map[? "player_eng"];
    if (ds_map_exists(_map, "player_eng_total")) global.load_eng_total = _map[? "player_eng_total"];

    global.return_room      = undefined;
    global.return_x         = undefined;
    global.return_y         = undefined;
    global.return_hp        = undefined;
    global.return_hp_total  = undefined;
    global.return_eng       = undefined;
    global.return_eng_total = undefined;

    global.is_loading_game = true;
    global.has_saved       = true;

    var _room_name  = _map[? "saved_room"];
    var _room_index = asset_get_index(_room_name);

    ds_map_destroy(_map);

    if (_room_index != -1)
    {
        global.spawn_from_door = false;
        global.spawn_x         = 0;
        global.spawn_y         = 0;
        room_goto(_room_index);
        return true;
    }

    return false;
}