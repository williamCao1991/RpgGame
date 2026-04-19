// Draw Event of your queue object
if (!instance_exists(obj_combat_switcher)) exit;

var temp_queue = ds_queue_create();
var i = 0;
var count = ds_queue_size(obj_combat_switcher.combat_queue);

var x1 = 90;
var y1 = -5;
var x2 = 220;
var y2 = y1 + (count * 10) + 5;

// Set transparency and color
draw_set_alpha(0.75);
draw_set_color(c_dkgray);

// Draw background box
draw_rectangle(x1, y1, x2, y2, false);

// Reset alpha so other stuff isn't transparent and text is white
draw_set_alpha(1);
draw_set_color(c_white);

// Loop through combat_queue
while (!ds_queue_empty(obj_combat_switcher.combat_queue)) {
    var item = ds_queue_dequeue(obj_combat_switcher.combat_queue);
    
    // Draw each item (stacked vertically)
    draw_text_transformed(100, 0 + (i * 10), item.display, 0.5, 0.5, 0);
    
    // Store item temporarily so we don't lose it
    ds_queue_enqueue(temp_queue, item);
    
    i++;
}

// Restore original queue
while (!ds_queue_empty(temp_queue)) {
    ds_queue_enqueue(obj_combat_switcher.combat_queue, ds_queue_dequeue(temp_queue));
}

ds_queue_destroy(temp_queue);