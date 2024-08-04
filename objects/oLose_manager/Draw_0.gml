/// @description Insert description here
// You can write your code in this editor

draw_self();

textCenter();

draw_text_transformed(x + 70,y + 15, valueDisplayScore,2,2,0);
draw_text_transformed(x + 70,y + 70, valueDisplayHighScore,2,2,0);

if room == Flap_room {
	if global.flapBirdScore >= 50 {
		myMedal = spr_Phoenix_medal;	
	} else if global.flapBirdScore >= 15{
		myMedal = spr_Gold_medal;
	} else if global.flapBirdScore >= 10{
		myMedal = spr_Silver_medal;
	} else if global.flapBirdScore >= 5{
		myMedal = spr_Bronze_medal;
	} else if global.flapBirdScore >= 0{
		myMedal = spr_No_medal;
	}
} else if room == Fly_room {
	if global.flyBirdScore >= 60{
		myMedal = spr_Gold_medal;
	} else if global.flyBirdScore >= 35{
		myMedal = spr_Silver_medal;
	} else if global.flyBirdScore >= 20{
		myMedal = spr_Bronze_medal;
	} else if global.flyBirdScore >= 0{
		myMedal = spr_No_medal;
	}
}

draw_sprite(myMedal, 0, x - 45,y + 33);

if displayHighScore {
	draw_sprite(spr_New_highscore, 0, x + 23, y + 30.5)	
}