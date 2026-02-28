scrollY = 0;
dragData = 0;
scrollTop = 0;

// Calculate total height: 6 achievements * ~280 pixels per box (including padding)
var total_list_height = instance_number(obj_achievements_parent) * 280;

// The "window" height (the area below the title where things are visible)
var visible_area_height = room_height - 200; 

// scrollBottom must be a POSITIVE number (the distance you can travel)
scrollBottom = max(0, total_list_height - visible_area_height);

