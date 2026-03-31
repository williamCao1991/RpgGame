enabled = true;

if (variable_global_exists("load_x") && variable_global_exists("load_y"))
{
    if (!is_undefined(global.load_x) && !is_undefined(global.load_y))
    {
        x = global.load_x;
        y = global.load_y;

        // Clear after using
        global.load_x = undefined;
        global.load_y = undefined;
    }
}