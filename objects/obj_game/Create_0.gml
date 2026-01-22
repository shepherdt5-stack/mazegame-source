/// game start

window_set_fullscreen(true);
draw_set_font(fnt_title);
global.paused = false;
global.has_clippers = false;
global.has_stick = false;
global.has_kayak = false;
global.score = 0;
global.burn_remaining = 0;
global.end_time = 0;
global.start_time = 0;
global.points = 0;
global.death_reason = "died";
global.on_water = false;
global.distance_traveled = 0;
global.bushes_removed = 0;
global.key_mode = -1;
global.dev_mode = false;
global.max_time = 300;
global.elapsed_time = 0;

global.sound_gain = 0.2;
global.player_speed = 8;

global.points_x = [0,480,960,1440,1920];
global.points_y = [0,270,540,810,1080];