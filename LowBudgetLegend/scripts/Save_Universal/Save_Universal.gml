function SaveData(){
              //can add more save data by adding more ds map adds. 
        var _saveFile = ds_map_create();
        ds_map_add(_saveFile, "Room1", json_stringify(Room1));     
              
              
       var _file = file_text_open_write("save_data.json");
    file_text_write_string(_file, json_encode(_saveFile));
    file_text_close(_file);
              

}