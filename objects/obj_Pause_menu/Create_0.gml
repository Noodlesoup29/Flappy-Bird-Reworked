/// @description Insert description here
// You can write your code in this editor

timer = 180;
secTimer = 3;
deleted_ = false;

myContinue = instance_create_depth(x,y - 30,depth-1, obj_Pause_menu_btn);
myQuit = instance_create_depth(x,y + 70,depth-1, obj_Pause_menu_btn);

myQuit.sprite_index = spr_Quit;

myContinue.myClickFunction = function() {
	
	if obj_Pause_menu.deleted_ == false {
		audio_play_sound(snd_Back_button,1,false);
	}
	
	obj_Pause_menu.deleted_ = true;
	
}

myQuit.myClickFunction = function() {
	if obj_Pause_menu.deleted_ == false {
		transitionStart(Menu, Cave_in,Cave_out);
		audio_play_sound(snd_Chose_sound,1,false);
		oPause.allObjs = noone;
		ds_list_clear(oPause.list_of_objs);
	}
}