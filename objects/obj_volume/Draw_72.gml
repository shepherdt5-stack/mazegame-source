/// 
depth = -1

if room == rm_death || room == rm_finish {instance_destroy()}

if global.sound_gain = 0 {
	sprite_index = spr_snd_0
} else if global.sound_gain = step {
	 sprite_index = spr_snd_1
} else if global.sound_gain = step2 {
	sprite_index = spr_snd_2
} else if global.sound_gain = step3 {
	sprite_index = spr_snd_3
}

