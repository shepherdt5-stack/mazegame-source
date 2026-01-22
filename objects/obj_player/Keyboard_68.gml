/// player movement right

if global.key_mode = -1 {global.key_mode = false}

if global.key_mode == false {
x += global.player_speed;
global.dir = "right";
}