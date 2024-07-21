/// @description Insert description here
// You can write your code in this editor

if image_alpha > 0 {
	image_alpha *= .96
}

if sway_right {
	image_angle += 1
} else {
	image_angle += 2
}

x += hSpeed;
y -= vSpeed;

if hSpeed > 0.01 {
hSpeed *= .95	
}


vSpeed -= 0.05
