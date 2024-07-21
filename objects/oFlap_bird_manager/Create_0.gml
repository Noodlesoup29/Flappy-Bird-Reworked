/// @description Insert description here
// You can write your code in this editor

global.flapBirdScore = 0;

spawnTimer = 0;

currentState = gameStates.Start;
movementMultiplier = 1;
myAlpha = 0;
spawnLoseManagerTimer = 30;
shakeOnce = true;
myPipe = noone;

createPipe = function() {
	
	if myPipe == noone {
		myPipe = instance_create_layer(room_width + 64,irandom_range(80,270),"Pipes", obj_Pipe_bottom);	
		myPipe.moveValue = 140;
	} else {
		
		with myPipe {
			moveValue -= move_number * oFlap_bird_manager.movementMultiplier;
		}
		
		if myPipe.moveValue < 0 { myPipe = noone; }
		
	}
	
}