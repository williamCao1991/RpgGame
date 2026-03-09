if (dragging)
{
    // move knob with mouse, but only within slider range
    x = clamp(mouse_x, slider_left, slider_right);

    // keep knob locked to the slider line
    y = slider_y;

    // convert knob position into a value from 0 to 1
    global.game_volume = (x - slider_left) / (slider_right - slider_left);

    // apply volume to the whole game
    audio_group_set_gain(audiogroup_default, global.game_volume, 0);
}