/// zombie collision

if global.burn_remaining > 0 || global.has_clippers {
	with (other) {
	instance_destroy();
	}
	if !global.has_clippers{global.burn_remaining --;}
	global.score += 5;
	audio_play_sound(snd_light,1,false,global.sound_gain);
} else {
	room_goto(rm_death);
	global.death_reason = "were infected";
}