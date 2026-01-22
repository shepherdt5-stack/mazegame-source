/// thick bush collision

if global.has_clippers {
	with (other) {
	instance_destroy();
	}
	global.score ++;
	global.bushes_removed ++;
	audio_play_sound(snd_light,1,false,global.sound_gain);
}
