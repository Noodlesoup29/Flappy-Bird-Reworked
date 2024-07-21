// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function TransitionSequence (_type) {
global.midTransition = true;
if (layer_exists("transition")) layer_destroy("transition");
var _lay = layer_create(-9999, "transition");
layer_sequence_create(_lay,room_width/2,room_height/2,_type);
}

function transitionStart(_room, _typeOut, _typeIn){
	
	audio_group_set_gain(Music,0,500);
	
	if !(global.midTransition) {
		
		global.roomTarget = _room;
		TransitionSequence(_typeOut);
		layer_set_target_room(_room);
		TransitionSequence(_typeIn);
		layer_reset_target_room();
		
		return true;
		
	}
	else return false;

}

function changeRoom(){
	audio_group_stop_all(Music);
	audio_group_set_gain(Music,1,500);
	room_goto(global.roomTarget);
	oPause.pause = false;
	instance_activate_all();
}

function TransitionFinished() {
	layer_sequence_destroy(self.elementID);
	global.midTransition = false;
}