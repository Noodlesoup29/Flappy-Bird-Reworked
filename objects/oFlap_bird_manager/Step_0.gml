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
		
		myAlpha = lerp(myAlpha,1,0.1);
		obj_Pause_btn.canClick = true;
		obj_Pause_btn.image_alpha = lerp(obj_Pause_btn.image_alpha,1,0.1);
		
		with obj_Bird_flap {
			if place_meeting(x,y,obj_Pipe_bottom) or place_meeting(x,y,obj_Pipe_top) or place_meeting(x,y,obj_Game_floor){
				instance_create_layer(room_width / 2, room_height / 2, "Managers" ,obj_Flash)
				other.currentState = gameStates.Lose;	
				grav = 1;
				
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

		with obj_Bird_flap {
			
			if !place_meeting(x,y,obj_Game_floor) {
				
				obj_Bird_flap.canFlap = false;
				sprite_index = spr_Bird_fall;
				image_angle -= 5
				x += hSpeed / 4;
				y -= grav;
			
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
							
							if global.flapBirdScore > global.flapBirdHighScore {
								lose_.displayHighScore = true;
								global.flapBirdHighScore = global.flapBirdScore;
							}
							
							lose_.valueDisplayScore = global.flapBirdScore;
							lose_.valueDisplayHighScore = global.flapBirdHighScore;
						}
					}
				}
				#endregion
				
			}
			
		}
	
	break;
	
}

