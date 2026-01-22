/// step event

image_speed = 1;
image_yscale = 1;
image_xscale = 1;

if global.on_water {
if global.dir == "up" {
	sprite_index = spr_player_kayak;
} else if global.dir = "down" {
	sprite_index = spr_player_kayak_down;
} else if global.dir = "left" {
	sprite_index = spr_player_kayak_left;
} else if global.dir = "right" {
	sprite_index = spr_player_kayak_right;} 
} else if global.has_clippers {
	sprite_index = spr_player_clippers;
} else if global.burn_remaining >= 3 {
	sprite_index = spr_player_stick_3
} else if global.burn_remaining >= 2 {
	sprite_index = spr_player_stick_2	
} else if global.burn_remaining >= 1 {
	sprite_index = spr_player_stick_1	
} else if global.has_stick {
	sprite_index = spr_player_stick;
} else {sprite_index = spr_player;}

global.on_water = false;

