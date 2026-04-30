// Re-initialize the achievement list scroll bounds here rather than in
// Create, because in fullscreen the window/GUI dimensions are not yet
// finalized when Create fires.  Room Start always runs after the display
// is fully settled, so the scrollable scripts get accurate values in
// every display mode (windowed, fullscreen, or after a resize).
if (scroll_needs_init)
{
    // Reset scroll state so we start cleanly at the top of the list
    scrollY      = 0;
    dragData     = 0;
    scrollTop    = 27;
    scrollBottom = noone;   // stays 0 until the scripts below set it

    // Set the Y position of the first (top) item in the list
    scr_scrollable_set_First_Item_Position(id, 27);

    // Set the Y position of the last (bottom) item in the list.
    // This script should compute scrollBottom = last_pos - viewport_height.
    // Because we are now in Room Start, the viewport height is correct.
    scr_scrollable_set_Last_Item_Position(id, 1046);
	// Force scrollBottom directly as a fallback if still not set
    if (scrollBottom == noone || scrollBottom <= 0) {
        scrollBottom = 1046 - display_get_gui_height();
    }

    scroll_needs_init = false;
}

// Achievement ID 2: Unlocks when player reaches stage 2 for the first time
if (room == rm_stage_2) {
	scr_unlock_achievement(2);
}