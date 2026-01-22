/// draw UI and HUD

switch(room) {
	case rm_start:
	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);
	draw_text_transformed_color(room_width/2,100,"Maze Runner",3,3,0,c_gray,c_ltgray,c_white,c_black,255);
	draw_text(room_width/2,room_height/2,
@"Welcome to the maze!

The aim of the game is to escape the maze.

Score points by burning bushes,
and eliminating enemies!

To beat the game,
you will need to use the stick
to burn down bushes to make your way
to the clippers,
which will help you escape;
by cutting down the bushes on the first level
and finding the secret hidden escape exit.

WASD | UDLR: Movement
K: Switch movement keys
Escape: Exit game
F11: Toggle fullscreen

>> PRESS ANY BUTTON TO START THE GAME <<");
	if  keyboard_check(vk_anykey) {
		room_goto(rm_1);
		audio_play_sound(snd_backtrack,1,true,global.sound_gain);
	}
	break
	case rm_finish:
	audio_stop_sound(snd_backtrack);
	if global.end_time = 0 {
		global.end_time = current_time;
		global.finish_time = (global.end_time - global.start_time) / 1000;
		
		if global.finish_time >= 150 {
			global.score += 10;
		} else if global.finish_time >= 130 {
			global.score += 30;
		} else if global.finish_time <= 80 {
			global.score += 100;
		}
	}
	
	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);
	draw_text_transformed_color(room_width/2,100,"Maze Runner",3,3,0,c_gray,c_ltgray,c_white,c_black,255);
	draw_text(room_width/2,room_height/2,
@"You escaped the maze!

In: "+string(global.finish_time)+" seconds"+@"
Traveled: "+string(round(global.distance_traveled/32))+" Blocks"+@"
Bushes removed: "+string(global.bushes_removed)+@"
Points: "+string(global.score)+ 
os_type == os_browser ? @"

>> REFRESH TO TRY AGAIN <<" :
@"

>> PRESS SPACE TO TRY AGAIN <<");
	if (keyboard_check(vk_space) && os_type != os_browser) {
		game_restart()
	}	
	break
	case rm_death:
	audio_stop_sound(snd_backtrack);
	if global.end_time = 0 {
		global.end_time = current_time;
		global.finish_time = global.elapsed_time;
		
		if global.finish_time >= 190 {
			global.score += 10;
		} else if global.finish_time >= 150 {
			global.score += 30;
		} else if global.finish_time > 120 {
			global.score += 50;
		} else if global.finish_time <= 120 {
			global.score += 100;
		}
	}
	
	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);
	draw_text_transformed_color(room_width/2,100,"Maze Runner",3,3,0,c_gray,c_ltgray,c_white,c_black,255);
	draw_text(room_width/2,room_height/2,
@"You "+string(global.death_reason)+@"

After: "+string(global.finish_time)+(global.elapsed_time > 1 ? " seconds" :" second")+ 
os_type == os_browser ? @"

>> REFRESH TO TRY AGAIN <<" :
@"

>> PRESS SPACE TO TRY AGAIN <<");
	if (keyboard_check(vk_space) && os_type != os_browser) {
		game_restart()
	}	
	break
	default:
	if global.start_time = 0 {
		global.start_time = current_time;
	}
	global.elapsed_time = (current_time - global.start_time)/1000
	if global.elapsed_time > global.max_time {
		global.death_reason = "passed out";
		global.elapsed_time = global.max_time
		room_goto(rm_death)
	}
	draw_set_halign(fa_left);
	draw_set_valign(fa_top);
	text = (global.dev_mode ? ("DEV MODE "+" Traveled: "+string(round(global.distance_traveled/32))+" Blocks Sound gain: "+string(global.sound_gain)+" "):"") + "Burns: " + string(global.burn_remaining) + " Score: " + string(global.score) + " Time: " + string(global.elapsed_time);
	flash = ceil((global.elapsed_time % 1)  -0.25) * 255;
	red_reduction = (global.elapsed_time >= 255 ? flash : 255 - global.elapsed_time);
	red = (global.elapsed_time >= 255 ? flash : 255);
	colour = make_color_rgb(red,red_reduction,red_reduction);
	draw_text_transformed_color(10,12,text,1,1,0,colour,colour,colour,colour,255);
	break
}