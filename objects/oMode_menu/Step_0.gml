/// @description Insert description here
// You can write your code in this editor

if y > (room_height / 2) + (room_height / 32) - 30{
	y = lerp(y, (room_height / 2) - 30, 0.075);
} else {
	
	if y > (room_height / 2) - 30{
		y -= 1;
	}
		
}

with flapModeBtn {
	y = other.y;
	image_alpha = other.image_alpha;
}

with flyModeBtn {
	y = other.y;
	image_alpha = other.image_alpha;
}

with hardModeBtn {
	y = other.y;
	image_alpha = other.image_alpha;
}

with exitBtn {
	y = other.y - 130;
	image_alpha = other.image_alpha;
}

if deleted_ {
	
	if image_alpha > 0 {
		image_alpha -= 0.05;
	} else {
		instance_destroy(self);		
		instance_destroy(flapModeBtn);		
		instance_destroy(flyModeBtn);		
		instance_destroy(hardModeBtn);		
		instance_destroy(exitBtn);		
	}
	
}