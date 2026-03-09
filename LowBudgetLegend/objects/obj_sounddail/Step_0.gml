var step = 0.05; // 5% change

// increase volume
if (keyboard_check_pressed(vk_right))
{
    global.game_volume += step;
}

// decrease volume
if (keyboard_check_pressed(vk_left))
{
    global.game_volume -= step;
}

// keep volume between 0 and 1
global.game_volume = clamp(global.game_volume, 0, 1);

// move knob to match volume
x = slider_left + ((slider_right - slider_left) * global.game_volume);
y = slider_y;

// apply volume
audio_group_set_gain(audiogroup_default, global.game_volume, 0);