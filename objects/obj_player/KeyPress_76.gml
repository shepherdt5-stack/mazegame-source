/// level moving

if global.dev_mode {
room_goto_next()
audio_play_sound(snd_next_level,1,false,global.sound_gain);
}