/// @description Insert description here
// You can write your code in this editor

global.flyBirdScore = 0;

spawnTimer = 0;

currentState = gameStates.Start;
movementMultiplier = 1;
myAlpha = 0;
arrowAlpha = 0;
spawnLoseManagerTimer = 30;
shakeOnce = true;
myPipe = noone;

createPipe = function() {
	
	if myPipe == noone {
		myPipe = instance_create_layer(room_width + 64,irandom_range(80,270),"Pipes", obj_Pipe_bottom);	
		myPipe.moveValue = 180;
	} else {
		
		with myPipe {
			
			if room == Flap_room {
				moveValue -= move_number * oFlap_bird_manager.movementMultiplier;
			} else if room == Fly_room {
				moveValue -= move_number * oFly_bird_manager.movementMultiplier;
			}
			
		}
		
		if myPipe.moveValue < 0 { myPipe = noone; }
		
	}
	
}