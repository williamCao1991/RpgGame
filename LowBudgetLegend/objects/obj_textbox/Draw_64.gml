draw_set_alpha(1);
draw_set_colour(c_white);
show_debug_message("Textbox exists at frame: " + string(get_timer()));



var x1 = 0;
var y1 = display_get_gui_height() -textbox_height;
var _w = display_get_gui_width();
var _h = display_get_gui_height();
display_set_gui_size(_w,_h);

accept_key = keyboard_check_pressed(ord("E"));


           
                            
             
              
              //making Text wrapping
              
              var tb_x =  (_w-textbox_width)/2;
              var tb_y =  _h -textbox_height -32;
              
              
                            

//set up for text box
if setup == false{
              setup = true;
            
              
              //loop pages to read text
              page_number = array_length(text);
              for (p = 0; p < page_number; p++){
                            
                            //finding the amount of char in each page and store it into text array
                         text_length[p]= string_length(text[p]);
                            
                            textbox_x_offset[p] = 0;
                            
              }
              
              
}

//typing the text

if draw_char < text_length[page]{
              
              draw_char += text_spd;
              draw_char = clamp(draw_char,0,text_length[page])
}

//skipping dialogue
if accept_key
{
              
              //if typing is done
              if draw_char == text_length[page]
              {
                            if page < page_number-1
                            {
                                page++;
                                draw_char = 0;          
                                          
                            }
                            else{
                                          //link text for option
                                          if option_number > 0
                                          {
                                                        src_create_textbox(option_link_id[option_pos]);
                                          }
                                          
                                          
                                          instance_destroy();
                            }
              }
              
              //if not done skipping
              else
              {
                            draw_char = text_length[page]
              }
}



//---------------textbox initial values--------------------
textb_img += text_img_spd;
textb_spr_w = sprite_get_width(textb_spr);
textb_spr_h = sprite_get_height(textb_spr);
show_debug_message("Sprite W: " + string(textb_spr_w) + " H: " + string(textb_spr_h));
show_debug_message("tb_x: " + string(tb_x) + " tb_y: " + string(tb_y));

//-------------------back of the textbox--------------------------
draw_set_color(c_black);
draw_rectangle(tb_x, tb_y, tb_x + textbox_width, tb_y + textbox_height, false);
draw_set_color(c_white);
draw_rectangle(tb_x, tb_y, tb_x + textbox_width, tb_y + textbox_height, true);


//-------------------draw text------------------
var _drawtext_x = tb_x + textbox_x_offset[page] + border;
var _drawtext_y = tb_y +border
var _drawtext = string_copy(text[page],1,floor(draw_char));

draw_set_font(fnt_npc);
              draw_set_valign(fa_top);
              draw_set_halign(fa_left);
              
draw_set_colour(c_white);
draw_text_ext(tb_x +textbox_x_offset[page] + border,tb_y+border,_drawtext,line_sep,line_width-(border *2));
draw_set_font(-1);



//---------------options--------------
if draw_char == text_length[page] && page == page_number -1
{
              
              //option selection
              option_pos += keyboard_check_pressed(ord("S")) - keyboard_check_pressed(ord("W"));
              option_pos = clamp(option_pos,0,option_number-1);
              
              
              var _op_space = 30;
              var _op_bord = 8;
              for (var op = 0; op < option_number; op++)
              {
                            var _option_width = string_width(option[op]) + _op_bord * 2;
        var _op_x = tb_x;
        var _op_y = tb_y - (_op_space * (option_number - op))-10;
        
        // draw option background
        draw_set_color(c_black);
        draw_rectangle(_op_x, _op_y, _op_x + _option_width, _op_y + _op_space - 4, false);
        draw_set_color(c_white);
        draw_rectangle(_op_x, _op_y, _op_x + _option_width, _op_y + _op_space - 4, true);
        //arrow
        
             var _arrow_x = _op_x - 24; 
             var _arrow_y = _op_y + (_op_space / 2);
             
             
             if (option_pos == op) 
             {
                 draw_sprite(arrow, 0, _arrow_x, _arrow_y);
             }
                            
                            
        // draw option text 

draw_set_valign(fa_top);  
draw_set_halign(fa_left); 


// Use the coordinates we calculated
draw_text(_op_x + _op_bord, _op_y + 6, option[op]);
    
    
              }
}
