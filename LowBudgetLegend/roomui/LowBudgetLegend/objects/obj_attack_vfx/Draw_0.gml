// grow + fade effect
var life = alarm[0] / 10; // 0 → 1 over lifetime

var size = 20 * (1 - life);
var alpha = life;

draw_set_alpha(alpha);
draw_set_color(c_red);
draw_circle(x, y, size, false);

draw_set_alpha(1);
draw_set_color(c_white);