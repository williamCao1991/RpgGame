// Step instructions helped developed by Gemini
//Prompt: I would like a scroll bar alongside the achievements in 
//the room so it is a third scrolling function
if (!instance_exists(obj_controller)) exit;

var _inst = obj_controller;
var _barX = surface_get_width(application_surface) - 40;	// moved barX declaration inside draw and step for dynamic setting.

// Check if mouse is clicking the bar area
if (mouse_check_button_pressed(mb_left)) {
    if (device_mouse_x_to_gui(0) > _barX && device_mouse_x_to_gui(0) < _barX + barWidth) {
        if (device_mouse_y_to_gui(0) > barY && device_mouse_y_to_gui(0) < barY + barHeight) {
            isDragging = true;
        }
    }
}

if (mouse_check_button_released(mb_left)) {
    isDragging = false;
}

// If dragging, calculate the new scroll position
if (isDragging) {
    var _mouseY = device_mouse_y_to_gui(0);
    
    // Calculate percentage of the bar clicked (0 to 1)
    var _percent = clamp((_mouseY - barY) / barHeight, 0, 1);
    
    // Tell the controller where to go
    // We map 0% to scrollTop (0) and 100% to -scrollBottom
    _inst.scrollY = -(_percent * _inst.scrollBottom);
    
    // Stop any "momentum" from the other scroll methods so it doesn't fight you
    _inst.dragData = 0; 
}