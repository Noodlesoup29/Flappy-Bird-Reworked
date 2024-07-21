/// @description Insert description here
// You can write your code in this editor

deleted_ = false;

flapModeBtn = instance_create_depth(x,y,depth-1, obj_Mode_button);
flyModeBtn = instance_create_depth(x,y,depth-1, obj_Mode_button);
hardModeBtn = instance_create_depth(x,y,depth-1, obj_Mode_button);
exitBtn = instance_create_depth(x + 110,y - 130,depth-1, obj_Mode_button);

flyModeBtn.sprite_index = spr_Flying_mode;
hardModeBtn.sprite_index = spr_Hard_mode;

exitBtn.sprite_index = spr_X_spr;
exitBtn.image_xscale /= 3;
exitBtn.image_yscale /= 3;

flapModeBtn.myClickFunction = function() {
	transitionStart(Flap_room,Cave_in,Cave_out);
	audio_play_sound(snd_Chose_sound,1,false);
	if oMode_menu.deleted_ == false {
		image_index = 1;
	}
	
}

flyModeBtn.myClickFunction = function() {
	transitionStart(Fly_room,Cave_in,Cave_out);	
	audio_play_sound(snd_Chose_sound,1,false);
	if oMode_menu.deleted_ == false {
		image_index = 1;
	}
	
}

exitBtn.myClickFunction = function() {
	
	if oMode_menu.deleted_ == false {
		audio_play_sound(snd_Back_button,1,false);	
	}
	
	oMode_menu.deleted_ = true;
	if oMode_menu.deleted_ == false {
		image_index = 1;
	}
	
}