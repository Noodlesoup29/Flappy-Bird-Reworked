/// @description Insert description here
// You can write your code in this editor

if room == Flap_room {
	x = x - myBackgroundSpeed * oFlap_bird_manager.movementMultiplier;
} else if room == Fly_room {
	x = x - myBackgroundSpeed * oFly_bird_manager.movementMultiplier;
}

if x < -1440 {
	x = ogX;	
}