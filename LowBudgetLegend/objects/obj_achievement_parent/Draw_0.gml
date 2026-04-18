draw_self();


draw_set_font(fnt_achievement_text);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

// Check to see if the achievement is is -1, if so do not read the array
if (achievement_id == -1) exit;

// Guard against global not being initialized yet
if (!variable_global_exists("achievements_unlocked")) exit;
if (!is_array(global.achievements_unlocked)) exit;
if (achievement_id >= array_length(global.achievements_unlocked)) exit;

// Check global array to see if an achievement is unlocked
var _is_unlocked = global.achievements_unlocked[achievement_id];

if (_is_unlocked) {
	// Draw unlocked achievements
	draw_set_color(c_black);
	draw_text(x + 640, y + 30, string(achievement_title));
	draw_text(x + 640, y + 115, string(achievement_desc));

	// Draw the achievement's specific sprite icon
	draw_sprite(spr_achievement_icons, achievement_id, x + 20, y + 20);
} else {
	// Draw locked achievements
	draw_set_color(c_dkgray);
	draw_text(x + 640, y + 30, string(achievement_title));
	
	draw_text(x + 640, y + 115, "???");
	draw_sprite(spr_locked_ach, 0, x + 20, y + 24)
}

draw_set_halign(fa_left);
draw_set_valign(fa_top);

