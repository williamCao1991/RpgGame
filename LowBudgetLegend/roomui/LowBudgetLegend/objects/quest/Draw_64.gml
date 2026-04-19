var str = "";

var i = 0 ; repeat(ds_quest_number){
              
              var stage = ds_quest[# 1,i];
              if(stage != -1){
                            
                            var arr = ds_quest[# 2,i];
                            if (stage < array_length(arr)) {
            str += "\n" + string_upper(ds_quest[# 0, i] + ": " + arr[stage]);
        } else {
                          ds_quest[#1,i ]=-1;
              }
              }
              ++i;
}



draw_set_font(fnt_menu);
draw_text_transformed(0,0,str,.5,.5,0);


if (jumpscare_active) {
    var _gui_w = display_get_gui_width();
    var _gui_h = display_get_gui_height();
    
   
    draw_sprite_stretched(Golden_Scar, 0, 0, 0, _gui_w, _gui_h);
}