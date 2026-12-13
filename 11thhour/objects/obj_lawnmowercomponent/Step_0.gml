if lawnmowertimer > 0 && lawnmowertimer != 1200 && !global.pause
{
	lawnmowertimer--
}


if lawnmowertimer == 1200
{
	complete = true
}
if point_distance(pullposog[0],pullposog[1],pullpos[0],pullpos[1]) > 25
{
	if !audio_is_playing(sfx_pull)
	{
		audio_play_sound(sfx_pull,0,1)
	}
}
else
{	
	if audio_is_playing(sfx_pull)
	{
		audio_stop_sound(sfx_pull)
	}
}
if !isactive 
{
	if audio_is_playing(sfx_pull)
	{
		audio_stop_sound(sfx_pull)
	}	
}

/*
if lawnmowertimer <= 0
{
	gameover()
}*/
if place_meeting(x,y,obj_mouse_room) && !global.componentactive  && obj_doodadcomponent.doodadtimer != 0 && !global.pause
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
if obj_doodadcomponent.doodadtimer == 0
{
	colorbutton = c_ltgrey
	isactive = false
}
