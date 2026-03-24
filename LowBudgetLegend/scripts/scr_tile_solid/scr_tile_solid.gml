function scr_tile_solid(tm, px, py) {
    if (tm == -1) return false;
    return tilemap_get_at_pixel(tm, px, py) != 0;
}