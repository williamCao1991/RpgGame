var str = "";

var i = 0 ; repeat(ds_quest_number){
              
              var stage = ds_quest[# 1,i];
              if(stage != -1){
                            var arr = ds_quest[# 2,i];
                            str +="\n"+string_upper(ds_quest[#0,i]+": "+ arr[stage]);
              }
              ++i;
}


draw_set_font(fnt_menu);
draw_text_transformed(0,0,str,.5,.5,0);