if isactive
{
	image_alpha = lerp(image_alpha,1,0.3)
}
else
{
	image_alpha = lerp(image_alpha,0,0.3)
}

if keyboard_check_pressed(vk_escape)
{
	if isactive
		isactive = false
}