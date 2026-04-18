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
                                          
                            break;
                            
                            case quest.Rogue:
                                          break;             
                            
              }
              

              i++
}