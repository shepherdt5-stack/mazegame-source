/// volume
p1_x = x;
p1_y = y;

p2_x = x + sprite_width;
p2_y = y + sprite_height;

if mouse_x >= p1_x && mouse_x <= p2_x && mouse_y >= p1_y && mouse_y <= p2_y  {
	if global.sound_gain < step3 {
	global.sound_gain += step; }
	else {global.sound_gain = 0}
	audio_sound_gain(snd_backtrack,global.sound_gain,100)
}

