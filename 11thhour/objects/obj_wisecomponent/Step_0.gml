if place_meeting(x,y,obj_mouse_room) && !global.componentactive && obj_doodadcomponent.doodadtimer != 0 && !global.pause
{
	colorbutton = c_ltgrey
	
	if mouse_check_button_pressed(mb_left)
	{
		isactive = true
		global.componentactive = true
		buffercheck = 10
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

if !doesparticles && puzzlepoop[0] == false && puzzlepoop[1] == false
{
	doesparticles = true
	complete = true
	audio_play_sound(sfx_wiseguycomplete,0,0)
	repeat 40
	{
		instance_create_depth(room_width/2,720,-1000,obj_confetti)
	}
}

if buffercheck > 0
{
	buffercheck--
}