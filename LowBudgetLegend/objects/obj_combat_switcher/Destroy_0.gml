// Clean up the combat queue DS to prevent memory leaks across encounters
if (ds_exists(combat_queue, ds_type_queue)) {
    ds_queue_destroy(combat_queue);
}