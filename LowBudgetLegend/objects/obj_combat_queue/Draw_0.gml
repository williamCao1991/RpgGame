// Draw Event of queue object
if (!instance_exists(obj_combat_switcher)) exit;

var count = ds_queue_size(obj_combat_switcher.combat_queue);
if (count == 0) exit;

var x1 = 90;
var y1 = -5;
var x2 = 220;
var y2 = y1 + (count * 10) + 5;

// Set transparency and draw background box
draw_set_alpha(0.75);
draw_set_color(c_dkgray);
draw_rectangle(x1, y1, x2, y2, false);
draw_set_alpha(1);
draw_set_color(c_white);

// Use a local array instead of ds_queue_create/destroy every frame
// This avoids GC pressure that was causing periodic frame spikes
var temp_arr = array_create(count);
var i = 0;

draw_set_font(fnt_small); // explicitly set font — prevents inheriting fnt_npc or any other large font

while (!ds_queue_empty(obj_combat_switcher.combat_queue)) {
    var item = ds_queue_dequeue(obj_combat_switcher.combat_queue);
    draw_text_transformed(100, 0 + (i * 10), item.display, 0.5, 0.5, 0);
    temp_arr[i] = item;
    i++;
}

// Restore original queue from array
for (var j = 0; j < count; j++) {
    ds_queue_enqueue(obj_combat_switcher.combat_queue, temp_arr[j]);
}

draw_set_font(-1); // reset to default font so nothing else is affected