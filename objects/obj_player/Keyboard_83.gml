/// player movement down

if global.key_mode = -1 {global.key_mode = false}

if global.key_mode == false {
y += global.player_speed;
global.dir = "down";
}