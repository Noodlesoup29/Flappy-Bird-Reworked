/// @description Insert description here
// You can write your code in this editor

if deleted_ {

	image_alpha = 0;
	myContinue.image_alpha = 0;
	myQuit.image_alpha = 0;

	timer--;
	secTimer -= 1 / room_speed;
	
	if timer < 0 {
		instance_destroy();
		instance_destroy(myContinue);
		instance_destroy(myQuit);
		
		oPause.allObjs = noone;
		ds_list_clear(oPause.list_of_objs);
		
		oPause.pause = false;
		instance_destroy(Paused_obj);
		
		instance_activate_all();
		
		obj_Bird_flap.grav = oPause.previousFlap;
	}
	
}