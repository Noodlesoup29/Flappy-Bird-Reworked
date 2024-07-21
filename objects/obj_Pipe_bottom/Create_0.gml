/// @description Insert description here
// You can write your code in this editor
image_xscale = .5;
image_yscale = .5;

myPipe = instance_create_layer(x,y,"Pipes", obj_Pipe_top); 

with myPipe {
	image_xscale = .5;
	image_yscale = .5;	
}

move_number = 2.5;
give_score = true;

if room == Fly_room {
	var nearestPipe_ = instance_nearest(x - 250,y,obj_Pipe_top);

	while (abs(y - nearestPipe_.y) > 55) {

		if y - nearestPipe_.y < 0 {
			y++;	
			//show_debug_message("UP")
		}
	
		if y - nearestPipe_.y > 0 {
			y--;
			//show_debug_message("DOWN")
		}
	
	}
}