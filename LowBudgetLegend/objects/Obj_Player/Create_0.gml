move_speed=2;

tilemap_desert = layer_tilemap_get_id("Desert_Tiles_Col")

class = [adventurer, knight, wizard, rogue];

items = [];
achievements = [];


var _hor = keyboard_check(ord ("D")) - keyboard_check(ord("A"));
var _ver = keyboard_check(ord ("S")) - keyboard_check(ord("W"));

move_and_collide((_hor * move_speed, _ver * move_speed, tilemap_desert))