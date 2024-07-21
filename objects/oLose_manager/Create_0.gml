/// @description Insert description here
// You can write your code in this editor

audio_play_sound(snd_Dizzy,1,false);

myBtnPlay = instance_create_depth(x - 70,y, depth - 1, obj_Lose_btn);
myBtnQuit = instance_create_depth(x + 90,y, depth - 1, obj_Lose_btn);

valueDisplayScore = 0;
valueDisplayHighScore = 0;
displayHighScore = false;

myBtnPlay.follow = id;
myBtnQuit.follow = id;

myBtnQuit.sprite_index = spr_Menu_button;

myBtnPlay.myClickFunction = function() {
	
	if room == Flap_room {
		transitionStart(Flap_room, Cave_in,Cave_out);
	} else if room == Fly_room{
		transitionStart(Fly_room, Cave_in,Cave_out);
	}
	
	audio_play_sound(snd_Chose_sound,1,false);
	
	saveGame();
	
}

myBtnQuit.myClickFunction = function() {
	transitionStart(Menu, Cave_in,Cave_out);
	audio_play_sound(snd_Chose_sound,1,false);
	
	saveGame();
}