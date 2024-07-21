/// @description Insert description here
// You can write your code in this editor

if place_meeting(x,y,oCursor) and mouse_check_button_pressed(mb_any) and global.midTransition == false{

	myClickFunction();
	
}

if place_meeting(x,y,oCursor) {
	image_index = 1;
} else {
	image_index = 0;
}