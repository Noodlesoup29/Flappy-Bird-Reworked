/// @description Insert description here
// You can write your code in this editor
if image_alpha > 0 {
	image_alpha -= 0.01
} else {
	instance_destroy(self);	
}

x += hSpeed;
y += vSpeed;

if abs(hSpeed) > 0.01 {
hSpeed *= .95	
}

vSpeed -= 0.01
