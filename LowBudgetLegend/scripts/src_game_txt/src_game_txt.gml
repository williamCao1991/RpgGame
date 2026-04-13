
//@param text_id
//@param has_met

function src_game_txt(_text_id,_has_met =false)

/*
 * 
 * This is the main scripts of the dialgue option for future characters so it will be  a ease of access instead of in each different npc object
 */
{
              switch(_text_id )
              {
                            case "bob":
                                          if (_has_met == false){
                            src_text("Hello there stranger. You seem unsual for the area we are in right now... Are you from here?");
                                
                                          
                                        src_option("No, Im from London WagWan G","bob -no");
                                        src_option("Yeah, I am from the place called LOW BUDGET LEGENDS","bob -yes");             
                            break;
                                                                      }
                                          else{
                                                        src_text("Shoo....go away now...do your job and or whatever you came here to do");
                                                        break;
                                          }
                            case "bob -yes":
                                          src_text("Ah....wait...is this what they call....fourth-wall breaking????");
                                            a = src_text("Well whatever....Since you here already, you can have this. I think this item will help you");
                                           var b  = "Well whatever....Since you here already, you can have this. I think this item will help you";
                                          
                                          
                                          global.boss_unlock = min(global.boss_unlock + 1, 3);
                                          instance_destroy(obj_boss_key_2);
                                          if(global.boss_unlock >0){
                                          var popup = instance_create_layer(Obj_Player.x, Obj_Player.y - 5, "Instances", obj_pickup_popup);
                                          
                                          
                                          //text popup for player
                                          popup.text = string_upper("Boss Key 2 Collected");
                                          popup.text_color = c_yellow;
                                          }
                                          
                                          break;
                            case "bob -no":
                                          src_text("Oh, I see.....You do look familiar....are you from the Hit Tv Show PeakyBlinders?");
                                          break;
                                          
                            case "gscar":
                            src_text("im Golden Scar"); 
                            break;                                         
              }
}