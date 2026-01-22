/// water collision

if !global.has_kayak {
	room_goto(rm_death);
	global.death_reason = "drowned";
}

image_speed = 1;
image_yscale = 0.75;
image_xscale = 0.75;

global.on_water = true;