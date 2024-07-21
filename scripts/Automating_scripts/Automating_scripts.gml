// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information

function textCenter() {
	
	draw_set_halign(fa_center);
	draw_set_valign(fa_center);
	
}

function shakeCamera(amt_) {

	oCamera.shakeNumber = amt_;
	
}

function playHitSounds1() {

	audio_play_sound(snd_Pipe_hit_2,1,false);
	audio_play_sound(snd_BirdPipe_hit_3,1,false);
	
}

function playHitSounds2() {

	audio_play_sound(snd_Pipe_hit_1,1,false);
	audio_play_sound(snd_Bird_floor_smash,1,false);
	
}