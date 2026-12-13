if place_meeting(x,y,obj_mouse_room) && obj_kidsmazecomponent.isactive && obj_kidsmazecomponent.isdrawing
{
	gameover("you touched the red")
}

if obj_kidsmazecomponent.isactive
{
	image_alpha = 0.1
	visible = true
}
else
{
	visible = false
}