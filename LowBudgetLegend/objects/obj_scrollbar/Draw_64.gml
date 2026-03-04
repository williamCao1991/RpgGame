// Code helped developed by Gemini
if (!instance_exists(obj_controller)) exit;

var _inst = obj_controller;

// Draw the Background Track
draw_set_color(c_dkgray);
draw_rectangle(barX, barY, barX + barWidth, barY + barHeight, false);

// We use -_inst.scrollBottom because scrollY is a negative value
// clamp() ensures the percentage stays between 0 (top) and 1 (bottom)
var _percent = clamp(_inst.scrollY / -_inst.scrollBottom, 0, 1);

var _handleY = barY + (_percent * (barHeight - handleHeight));

// Draw the Handle
draw_set_color(c_white);
draw_rectangle(barX, _handleY, barX + barWidth, _handleY + handleHeight, false);