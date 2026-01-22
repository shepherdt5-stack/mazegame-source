/// stick collection

global.has_stick = true;

with (other) {
	instance_destroy();
}

global.score ++;

audio_play_sound(snd_pickup,1,false,global.sound_gain);