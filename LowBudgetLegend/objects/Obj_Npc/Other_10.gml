if (interaction_player == false) {
    // Return the first dialogue
    other.current_text = Dialogue_Interaction[0]; 
    interaction_player = true;
} else {
    // Return the second dialogue
    other.current_text = Dialogue_Interaction[1];
}

// Tell the player we are now talking
other.current_talking = true;