if place_meeting(x,y,obj_mouse_room) && !global.componentactive
{
	colorbutton = c_ltgrey
	
	if mouse_check_button_pressed(mb_left)
	{
		isactive = true
		global.componentactive = true
		audio_play_sound(sfx_componentopen,0,0)
	}
}
else
{
	colorbutton = c_white
}

if !isdraggingvalve
{
	
}

if isdraggingvalve
{
	
}
if !mouse_check_button(mb_left) || !global.componentactive
{
	isdraggingvalve = false	
}