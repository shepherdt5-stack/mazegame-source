/// level moving

if global.dev_mode {
if (room != rm_1) {room_goto_previous(); audio_play_sound(snd_next_level,1,false,global.sound_gain);}
}