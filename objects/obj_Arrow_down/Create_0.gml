/// @description Insert description here
// You can write your code in this editor

isHeld = function() {

	if (place_meeting(x,y, oCursor) and mouse_check_button(mb_any)) or keyboard_check(vk_down) {
		return true;	
	}
	
	return false;
	
}