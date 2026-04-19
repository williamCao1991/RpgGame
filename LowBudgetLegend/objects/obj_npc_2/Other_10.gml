
//Create the textbox
var _tb = instance_create_layer(0, 0, "Instances", obj_textbox);


with (_tb) {
    // This calls  central function and passes the NPC's name
    page_number = 0;
    option_number = 0;          
    src_game_txt(other.npc_name,global.npc_data.caseynpc2_met); 
    
    // Reset the setup so it calculates lengths for the new text
    setup = false; 
    page = 0;
    draw_char = 0;
}

//Clear the input so it doesn't close immediately
io_clear();
global.npc_data.caseynpc2_met = true;

//Lock the player
if (instance_exists(Obj_Player)) {
    Obj_Player.current_talking = true;
}