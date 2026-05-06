//@param text_id
//@param has_met

function src_game_txt(_text_id, _has_met = false)

/*
 * 
 * This is the main scripts of the dialogue option for future characters so it will be a ease of access instead of in each different npc object
 */
{
    switch (_text_id)
    {
        case "bob":
            if (_has_met == false) {
                src_text("Hello there stranger. You seem unusual for the area we are in right now... Are you from here?");
                src_option("No, Im from London WagWan G", "bob -no");
                src_option("Yeah, I am from the place called LOW BUDGET LEGENDS", "bob-yes");
                break;
            } else if(obj_quest.ds_quest[#1, quest.keys] = 0){
                src_text("You still want something?");
                src_text("Fine Heres a key or whatever. Found it while using the restroom.");
               src_text("Shoo....go away now...do your job or whatever you came here to do");
             
              
               obj_quest.ds_quest[# 1, quest.keys] = 1;
              if(obj_boss_key_2){
              instance_destroy(obj_boss_key_2);
              }
              global.boss_unlock = min(global.boss_unlock + 1, 3);

var popup = instance_create_layer(x, y - 3, "Instances", obj_pickup_popup);
popup.text = "KEYS " + string(global.boss_unlock) + "/3";
popup.text_color = c_yellow;
              break;
}
              else
                            src_text("leave me be and do what needs to be done.")
              
                break;

            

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
            if (_has_met == false) {
                src_text("Please Find My Golden Scar!");
                src_option("Why would I? get out of my way", "casey-no");
                src_option("Sure I do not mind. Where would it be?", "casey-yes");
            } else {
                if (global.npc_data.caseop1) {
                    src_text("Screw off Dude");
                } else {
                    if ((obj_quest.ds_quest[# 1, quest.Loot] == 1 && global.npc_data.caseop2 = true) || obj_quest.ds_quest[#1, quest.Loot] == -1){
                        src_text("THANK YOU");
                        src_text("Now I CAN FINALLY PLAY FORNITE");
                            global.npc_data.caseop3 = true;
                            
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
            obj_quest.ds_quest[# 1, quest.Loot] = 0;
            break;

        // -------------------------------------------------------
        // Chester — ADD YOUR TEAM'S DIALOGUE BELOW
        // -------------------------------------------------------
        case "chester":
            if (_has_met == false) {
                src_text("...");
                src_text("Oh. A visitor. It has been a while.");
                src_option("Who are you?", "chester-who");
                src_option("I'll leave you alone.", "chester-leave");
              
            }  else{       
               if(global.npc_data.chesteracpt){
src_game_txt("Traveler!");
src_game_txt("Any Good News Yet?");
break;
} if(global.npc_data.chesterdenied){
src_game_txt("Hello Traveler");
break;
}
              /*if (global.boss_defeated = true){
                src_text("I see you defeated the Calamity that Plagues the world....");
                src_text("I guess I can entrust you with one thing.");
                src_text("In this city of flames...I have a daughter....Christine");
                src_text("Shes stuck in this...horror and I can't help her.");
                src_text("Please do me this favor as a worrying Father and I shall assist you in the next stage.");
                src_option("I mean whats one more damsel I can save hurt me?","chester-accepted");
                src_option("Im sorry but I feel too tired","chester-denied");
              break;}*/


              
             
                src_text("You again. Good to see you are still standing.");
              break;
}

        case "chester-who":
            src_text("Chester. That is all you need to know for now.");
            src_text("Come back when you have proven yourself.");
            break;

        case "chester-leave":
            src_text("Wise choice. For now.");
            break;   
       case "chester-accepted":
              src_game_txt("Grace be upon you. My daughter is in one of the ruin cities around here.");
              src_game_txt("She is lost...and...Something is holding her");
              src_game_txt("Please Find Her.")
              src_game_txt("Thank you merciful Warrior, I pray for your return with my daughter");
              obj_quest.ds_quest[#1, quest.daughter] =0;
              global.npc_data.chesteracpt = true;
              
              break;
       case "chester-denied":
              src_text("...That is fine traveler....Be on your way");
              global.npc_data.chesterdenied = true;
    }
}