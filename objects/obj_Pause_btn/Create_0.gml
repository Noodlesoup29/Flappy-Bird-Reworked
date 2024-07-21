/// @description Insert description here
// You can write your code in this editor

canClick = false;
image_alpha = 0;

isClicked = function() {

	if place_meeting(x,y,oCursor) and mouse_check_button_pressed(mb_any) and canClick {
		return true;	
	}
	
	return false;
	
}