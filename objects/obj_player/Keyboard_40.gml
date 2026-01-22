/// player movement down

if global.key_mode = -1 {global.key_mode = true}

if global.key_mode == true {
y += global.player_speed;
global.dir = "down";
}