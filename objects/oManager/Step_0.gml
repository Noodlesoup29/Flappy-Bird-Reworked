/// @description Insert description here
// You can write your code in this editor

if global.musicOn {
	
	if resetMusic {
		audio_group_set_gain(Music,1,0);
		resetMusic = false
	}
	
} else {
	resetMusic = true;
	audio_group_set_gain(Music,0,0);
}

if global.soundOn {
	audio_group_set_gain(Sounds,1,0);
} else {
	audio_group_set_gain(Sounds,0,0);
}

if room == Menu {
	
	if !audio_is_playing(Jelly2) {
		audio_play_sound(Jelly2,1,false);
	}
	
	audio_stop_sound(Jelly3);
		
} 

if room == Flap_room or room == Fly_room {

	audio_stop_sound(Jelly2);
	
}