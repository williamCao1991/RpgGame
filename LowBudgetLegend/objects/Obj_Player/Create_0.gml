// Only place player at saved position if loading a save
if (global.is_loading_game)
{
    if (!is_undefined(global.load_x) && !is_undefined(global.load_y))
    {
        x = global.load_x;
        y = global.load_y;
    }

    global.load_x = undefined;
    global.load_y = undefined;
    global.is_loading_game = false;
}
move_speed = 2;

class = ["adventurer", "knight", "wizard", "rogue"];

items = [];
achievements = [];

current_talking = false;
encounter_timer = 0;

hp = 50;
hp_total = hp;
damage = 10;