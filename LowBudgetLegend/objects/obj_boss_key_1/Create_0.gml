if (variable_global_exists("npc_data") && global.npc_data.key_1) {
    instance_destroy();
    exit;
}