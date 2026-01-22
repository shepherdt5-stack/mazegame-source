/// player movement right

if global.key_mode = -1 {global.key_mode = true}

if global.key_mode == true {
x -= global.player_speed;
global.dir = "left";
}

