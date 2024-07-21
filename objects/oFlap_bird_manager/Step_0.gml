/// @description Insert description here
// You can write your code in this editor

switch currentState {

	case gameStates.Start:
		obj_Bird_flap.canFlap = false;
		
		if mouse_check_button_pressed(mb_any) {
			currentState = gameStates.Initialize;	
		}
		
	break;
	
	case gameStates.Initialize:
	
		obj_Tap_to_fly.image_alpha = lerp(obj_Tap_to_fly.image_alpha,0,0.1);
		
		if !audio_is_playing(Jelly3) {
			audio_play_sound(Jelly3,1,false);
		}
		
		if obj_Bird_flap.x > 55 {
			obj_Bird_flap.x -= 2;	
		} else {
			obj_Bird_flap.canFlap = true;
			currentState = gameStates.Play;	
			instance_destroy(obj_Tap_to_fly);
		}	
		
	break;
	
	case gameStates.Play:
		
		createPipe();
		
		if !audio_is_playing(Jelly3) {
			audio_play_sound(Jelly3,1,false);
		}
		
		myAlpha = lerp(myAlpha,1,0.1);
		obj_Pause_btn.canClick = true;
		obj_Pause_btn.image_alpha = lerp(obj_Pause_btn.image_alpha,1,0.1);
		
		with obj_Bird_flap {
			if place_meeting(x,y,obj_Pipe_bottom) or place_meeting(x,y,obj_Pipe_top) or place_meeting(x,y,obj_Game_floor){
				instance_create_layer(room_width / 2, room_height / 2, "Managers" ,obj_Flash)
				other.currentState = gameStates.Lose;	
				grav = 1;
				
				playHitSounds1();
				
				if !place_meeting(x,y,obj_Game_floor) {
					repeat 10 {
						instance_create_layer(x,y + 10,"Bird_objs", obj_Feather);
					}
				}
		
			}
		}
	
	break;
	
	case gameStates.Lose:
	
		createPipe();
		movementMultiplier = lerp(movementMultiplier,0,0.05);
		myAlpha = lerp(myAlpha,0,0.1);			
		obj_Pause_btn.canClick = false;
		
		obj_Pause_btn.image_alpha *= 0.93;
		
		audio_group_set_gain(Music,0,500);

		with obj_Bird_flap {
			
			canFlap = false;
			
			if !place_meeting(x,y,obj_Game_floor) {
				
				obj_Bird_flap.canFlap = false;
				sprite_index = spr_Bird_fall;
				image_angle -= 5
				x += hSpeed / 4;
				y -= grav;
				
				if grav < 0 {
					if fall_sound {
						audio_play_sound(snd_Fall,1,false);		
						fall_sound = false;
					}
				}
			
				if grav > -8 {
					grav -= 0.2;
				}
				
			} else {
				
				y = obj_Game_floor.bbox_top - 5;
				image_speed = hSpeed;
				x += hSpeed;
				
				if other.shakeOnce {
					shakeCamera(3);	
					other.shakeOnce = false;
					playHitSounds2()
					
					repeat 10 {
						instance_create_layer(x,y,"Bird",obj_Dust);	
						instance_create_layer(x,y,"Bird",obj_Dirt);	
					}
				}
				
				if hSpeed > 0 {
					sprite_index = spr_Bird_roll;
					hSpeed *= .90;
				}
				
				#region Lose code
				if hSpeed < 0.1 {
					sprite_index = spr_Bird_flat;
					rotation_number = 0
					image_angle = 0;
					
					if other.spawnLoseManagerTimer > 0 {
						other.spawnLoseManagerTimer--;	
					} else {
						if !instance_exists(oLose_manager) {
							var lose_= instance_create_layer(room_width/2, 635, "Lose_layer", oLose_manager);
							
							if global.flapBirdScore > global.highscore {
								lose_.displayHighScore = true;
								global.highscore = global.flapBirdScore;
							}
							
							if global.flapBirdScore >= 50 {
								global.gotChamp = true;	
							}
							
							lose_.valueDisplayScore = global.flapBirdScore;
							lose_.valueDisplayHighScore = global.highscore;
						}
					}
				}
				#endregion
				
			}
			
		}
	
	break;
	
}

