var grid = ds_quest;

var i = 0; repeat(ds_quest_number){
              
              switch (i){
                            #region Finding all Keys
                            case quest.keys:
                                          
                                          switch (grid[# 1,i]) {
                                                        case -1: break;
                                                        case 0:
                                                        
                                                            
                                                            if (global.boss_unlock =1){
                                                                      grid[#1,i] +=1;
                                                                
                                                                      
                                                        }
                                                                      break;
                                                        case 1:
                                                                      if (global.boss_unlock =2) {
                                                                                    grid[# 1,i] +=1;
                                                                                    	
                                                                                    } 
                                                                      break;
                                                        case 2: 
                                                                      if(global.boss_unlock =3){
                                                                                    grid[# 1,i] +=1;
                                                                      }             
                                          	
                                          }
                            
                            break;
                            #endregion
                            
                            case quest.Loot:
                                          if(room == rm_stage_2){

                                                        if(point_distance(Obj_Player.x,Obj_Player.y, 31,700) < 20){
                                                                      
                                                                      jumpscare_active = true;
                                                                      jumpscare_timer = 60;
                                                                      grid[# 1,i]+= 1;
                                                                      
                                                                      
                                                                    
                                                        }
                                          }
                                          
                            break;
                            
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
 