if (keyboard_check_pressed(vk_escape))
{
    // Toggle pause state
    global.paused = !global.paused;

    // Show/hide pause UI layer
    layer_set_visible("PauseLayer", global.paused);
}

if (global.paused)
{
    exit; // stops rest of Step logic in objects (if used carefully)
}