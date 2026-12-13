if place_meeting(x,y,obj_mouse_room) && !global.componentactive && obj_doodadcomponent.doodadtimer != 0 && !global.pause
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

if microwavetimer > 0 && !global.pause
{
	if microwaving
	{
		microwavetimer--
	}
}

if microwavetimer == 0
{
	if !complete
	{
		complete = true
		audio_play_sound(sfx_microwavedone,0,0)
	}
}
if microwaving && microwavetimer > 0 && isactive
{
	if !audio_is_playing(sfx_microwaving)
	{
		audio_play_sound(sfx_microwaving,0,1)
	}
}
else
{
	if audio_is_playing(sfx_microwaving)
	{
		audio_stop_sound(sfx_microwaving)
	}
}

if microwaving && !microwavetimer == 0
{
	shakelittle = 5
}
if !microwaving || microwavetimer == 0
{
	shakelittle = 0
}