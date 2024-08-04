/// @description Insert description here
// You can write your code in this editor


#region Flap code
if canFlap {
	
	#region Tap to fly code
	if room == Flap_room {
		y -= grav;
		image_angle = img_ang
		
		if y < 0 {
			grav = -4;	
		}

		if grav > -8 {
			grav -= 0.3;
		}
	
		if flappedOnce {
			img_ang = lerp(img_ang,grav * 7,0.15);
		} else {
			if grav > -3 {
				img_ang = lerp(img_ang,20,0.2);
			} else {
				img_ang = lerp(img_ang,grav * 7,0.15);
			}
		}
		
		if keyboard_check(vk_space) or mouse_check_button(mb_any) {
				
			if inputBufferFix {
				inputBufferTimeFix++;
				if inputBufferTimeFix > 5 {
					inputBufferFix = 0;	
				}
			} else {
				inputBufferTimeFix = 0;	
			}
				
		} else {
			flapOnce = true;
			inputBufferFix = true;
			inputBufferTimeFix = 0;
		}

		if inputBufferTimeFix > 0 and flapOnce{
			audio_play_sound(snd_Flap,1,false);
			grav = 5;
			flappedOnce = false;
			flapOnce = false;
		}
	}
	#endregion
	
	#region Arrows to fly code
	if room == Fly_room {
	
		if obj_Arrow_down.isHeld() {
			y += 3;
			targetAngle = -20;
		} else if obj_Arrow_up.isHeld() and y > 0{
			y -= 3;
			targetAngle = 20;
		} else {
			targetAngle = 0;
		}
		
		image_angle = lerp(image_angle, targetAngle, 0.1);
	
	}
	#endregion
	
}
#endregion