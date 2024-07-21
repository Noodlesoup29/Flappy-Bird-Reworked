/// @description Insert description here
// You can write your code in this editor

if room == Flap_room {
	x -= move_number * oFlap_bird_manager.movementMultiplier;

	if oFlap_bird_manager.currentState == gameStates.Lose {
		give_score = false;	
	}
}

if room == Fly_room {
	x -= move_number * oFly_bird_manager.movementMultiplier;

	if oFly_bird_manager.currentState == gameStates.Lose {
		give_score = false;	
	}
}

myPipe.x = x;
myPipe.y = y;

if obj_Bird_flap.x > x {
	
	if give_score {
		
		if room == Flap_room {
			global.flapBirdScore++;
		} else if room == Fly_room {
			global.flyBirdScore++;
		}
		
		audio_play_sound(snd_Coin,1,false);
		
		give_score = false;
	}
	
}

if x < -50 {
	
	instance_destroy(myPipe);
	instance_destroy();
	
}