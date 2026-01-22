/// campfire collision

if global.has_stick && global.burn_remaining != 3 {
	global.burn_remaining = 3;
	audio_play_sound(snd_light,1,false,global.sound_gain);
}