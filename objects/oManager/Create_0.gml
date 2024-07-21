/// @description Insert description here
// You can write your code in this editor

randomize();

global.midTransition = false;
global.roomTarget = noone;

global.musicOn = true;
global.soundOn = true;

global.flapBirdHighScore = 0;
global.flyBirdHighScore = 0;

enum gameStates {

	Start,
	Initialize,
	Play,
	Lose
	
}