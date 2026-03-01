var _wheel = mouse_wheel_down() - mouse_wheel_up();

if (_wheel != 0) {
   // Add to dragData so the wheel "pushes" the list
   dragData -= _wheel * 15;
}