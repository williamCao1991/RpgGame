function SaveNewGame(){
              //can add more save data by adding more ds map adds. 
        var _saveFile = ds_map_create();
        ds_map_add(_saveFile, "rm_stage_1", json_stringify(rm_stage_1));     
		//ds_map_add(_saveFile, "achievements", json_stringify(global.achievements_unlocked)); 
              
       var _file = file_text_open_write("save_data.json");
    file_text_write_string(_file, json_encode(_saveFile));
    file_text_close(_file);
        
		ds_map_destroy(_saveFile);

}