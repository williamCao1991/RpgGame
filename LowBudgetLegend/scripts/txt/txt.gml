//@param text

function src_text(_text){
              //this will function as the storage for all the npcs text strings to display
              text[page_number] = _text;
              
              page_number++;

}


//@param option
//@param link_id
function src_option(_option,_link_id){
              
              //this functions provides a selction option for npc dialogue choices
              option[option_number] = _option;
              option_link_id[option_number]  = _link_id;
              
              option_number ++;
              
}

//@param text_id
function src_create_textbox(_text_id){
              //this is to create npc text boxes with the potential option
              
              with (instance_create_depth(0,0,-99999,obj_textbox))
              {
                  
        src_game_txt(_text_id);
                
              }
}

