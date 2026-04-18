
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
                                        src_option("Yeah, I am from the place called LOW BUDGET LEGENDS","bob-yes");             
                            break;
                                                                      }
                                          else{
                                                        src_text("Shoo....go away now...do your job and or whatever you came here to do");
                                                         break;}
                                          
                                          
                            case "bob-yes":
                                          src_text("Ah....wait...is this what they call....fourth-wall breaking????");
                                          src_text("Well Whatever");
                                          src_text("Heres The Main Quest");
                                          if (instance_exists(obj_quest)) {
    obj_quest.ds_quest[# 1, quest.keys] = 0;
}
                                          
                                          break;
                            case "bob -no":
                                          src_text("Oh, I see.....You do look familiar....are you from the Hit Tv Show PeakyBlinders?");
                                          break;
                                          
                            case "casey":
                                          if(_has_met = false){
                            src_text("Please Find My Golden Scar!");
                                                        src_option("Why would I? get out of my way","casey-no");
                                                        src_option("Sure I do not mind. Where would it be?","casey-yes")
                                          }else{
                                                        if(global.npc_data.caseop1){
                                                                      src_text("Screw off Dude");
                                                        }else {
                                                                      if(obj_quest.ds_quest[#1,quest.Loot]==1){
                                                        	src_text("THANK YOU");
                                                                      src_text("Now I CAN FINALLY PLAY FORNITE");
                                                                                    break;
                                                                      }
                                                                      
                                                                                    src_text("did you find it yet?");
                                                                      break;
                                                        }
                                          }
                                          
                                           
                            break;
                            case "casey-no":
                                          src_text("SCREW YOU THEN");
                                          global.npc_data.caseop1 = true;
                                          break;
                            case "casey-yes":
                                          src_text("I CANT WAIT");
                                          global.npc_data.caseop2 = true;
                                          obj_quest.ds_quest[# 1,quest.Loot]=0;
                                          
                                          break;                                         
              }
}