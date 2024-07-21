/// @description Insert description here
// You can write your code in this editor

randomize();

global.midTransition = false;
global.roomTarget = noone;

global.musicOn = true;
global.soundOn = true;
resetMusic = true;


global.highscore = 0;
global.flyBirdHighScore = 0;
global.gotChamp = false;

audio_group_load(Music);
audio_group_load(Sounds);

enum gameStates {

	Start,
	Initialize,
	Play,
	Lose
	
}

loadGame();