if place_meeting(x,y,obj_mouse_room) && !global.componentactive && obj_doodadcomponent.doodadtimer != 0 && !global.pause
{
	colorbutton = c_ltgrey
	
	if mouse_check_button_pressed(mb_left)
	{
		isactive = true
		global.componentactive = true
		inputbuffer = 10
		audio_play_sound(sfx_componentopen,0,0)
	}
}
else
{
	colorbutton = c_white
}
if obj_doodadcomponent.doodadtimer == 0
{
	colorbutton = c_ltgrey
	isactive = false
}

if inputbuffer > 0
	inputbuffer--
if array_length(cutwires) == array_length(wirestocut)
{
	complete = true
}
else
{
	complete = false	
}