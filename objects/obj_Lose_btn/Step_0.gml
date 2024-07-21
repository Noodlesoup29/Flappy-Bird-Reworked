/// @description Insert description here
// You can write your code in this editor

if place_meeting(x,y,oCursor) and mouse_check_button_pressed(mb_any) and global.midTransition == false{

	myClickFunction();
	
}

if keyboard_check_pressed(vk_space) {
	if room == Flap_room {
		transitionStart(Flap_room, Cave_in,Cave_out);
	} else if room == Fly_room{
		transitionStart(Fly_room, Cave_in,Cave_out);
	}
}