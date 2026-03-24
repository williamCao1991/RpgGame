/*
 * Text Box Gui
 *Builds a text box for the player to see what is the NPC talking about
 * 
 * arg: bool current_talking
 * returns a text box on players screen
 */

if (current_talking == true){
              var x1 = 0;
              var y1 = display_get_gui_height() -160;
              var x2 = display_get_gui_width();
              var y2 = display_get_gui_height();
              
                            
              draw_set_color(c_white);
              draw_rectangle(x1,y1,x2,y2,false);
              
              //making Text wrapping
              
              var text_x =  x1 + 32;
              var text_y =  y1 + 32;
              
              var line_sep = 48;
              
              var max_w = x2 - (32*2);
              
              
              draw_set_color(c_black);
              draw_text_ext(text_x,text_y,current_text,line_sep,max_w);
                            
              
}