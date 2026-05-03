if (variable_global_exists("npc_data") && global.npc_data.key_2) {
    instance_destroy();
    exit;
}