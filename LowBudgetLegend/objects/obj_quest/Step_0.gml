var grid = ds_quest;

var i = 0; repeat(ds_quest_number){
              
              switch (i){
                            #region Finding all Keys
                            case quest.keys:
                                          
                                          switch (grid[# 1,i]) {
                                                        case -1: break;
                                                        case 0:
                                                        
                                                            
                                                            if (global.boss_unlock =1){
                                                                      grid[#1,i] =1;
                                                                
                                                                      
                                                        }
                                                                      break;
                                                        case 1:
                                                                      if (global.boss_unlock =2) {
                                                                                    grid[# 1,i] =2;
                                                                                    	
                                                                                    } 
                                                                      break;
                                                        case 2: 
                                                                      if(global.boss_unlock =3){
                                                                                    grid[# 1,i] =3;
                                                                      }           
                                                                      break;  
                                          	case 3: 
                                                                      if (global.boss_defeated = true){
                                                                                    grid[#1, i] = -1;
                                                                      }
                                          }
                            
                            break;
                            #endregion
                            
                            case quest.Loot:
    // This debug message will tell you if the switch is even reaching this case
    // show_debug_message("Loot Logic Active - Stage: " + string(grid[# 1, i]));

<<<<<<< Updated upstream
    switch(grid[# 1, i]) {
        case -1: 
=======
    switch (i){

        #region Finding all Keys
        case quest.keys:
            switch (grid[# 1,i]) {
                case -1: 
                    break;

                case 0:
                    if (global.boss_unlock == 1) {
                        grid[#1,i] += 1;
                    }
                    break;

                case 1:
                    if (global.boss_unlock == 2) {
                        grid[#1,i] += 1;
                    }
                    break;

                case 2:
                    if (global.boss_unlock == 3) {
                        grid[#1,i] += 1;
                    }
                    break;

                case 3:
                    if (global.boss_defeated) {
                        grid[#1,i] = -1;
                    }
                    break;
            }
        break;
        #endregion


        case quest.Loot:
            switch(grid[# 1, i]) {

                case -1:
                    break;

                case 0:
                    if (room == rm_stage_2) {
                        if (point_distance(Obj_Player.x, Obj_Player.y, 31, 700) < 40) {
                            jumpscare_active = true;
                            jumpscare_timer = 60;
                            playAudio(-1, Daddynite);
                            grid[# 1, i] = 1;
                        }
                    }
                    break;

                case 1:
                    if (global.npc_data.caseop3) {
                        grid[# 1, i] = -1;
                    }
                    break;
            }
        break;


        case quest.Rogue:
>>>>>>> Stashed changes
            break;

        case 0:
            if (room == rm_stage_2) {
                if (point_distance(Obj_Player.x, Obj_Player.y, 31, 700) < 40) { // Increased to 40 to be safe
                    jumpscare_active = true;
                    jumpscare_timer = 60;
                            playAudio(-1,Daddynite);
                    grid[# 1, i] = 1;
                }
            }
            break; // Closes case 0

        case 1:
            if (global.npc_data.caseop3 == true) {
                grid[# 1, i] = -1;
            }
            break; // Closes case 1
    } // Closes the INTERNAL switch (grid stage)
    break; // Closes the EXTERNAL case (quest.Loot)
                            case quest.Rogue:
                                          break;             
                            
              }
              

              i++
}
if (jumpscare_active) {
    jumpscare_timer -= 1;
    if (jumpscare_timer <= 0) {
        jumpscare_active = false;
    }
}
 