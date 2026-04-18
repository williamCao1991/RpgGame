// slider width
slider_width = 300;

// center the slider
slider_left = x - slider_width / 2;
slider_right = x + slider_width / 2;

// lock vertical position
slider_y = y;

// starting volume
if (!variable_global_exists("game_volume"))
{
    global.game_volume = 1;
}

// position knob based on volume
x = slider_left + ((slider_right - slider_left) * global.game_volume);
y = slider_y;