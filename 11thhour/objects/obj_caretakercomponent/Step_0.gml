if !global.pause
{
	timerfood--
	washtimer--
}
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

if happytimer > 0
{
	happytimer--
	if ratspr != spr_rateat && ratspr != spr_ratwash
	{
		ratspr = spr_ratemotion
		ratindex = 1
	}
}
if happytimer == 0
{
	if timerfood <= 15 *60 || washtimer <= 15*60
	{
		if ratspr == spr_ratemotion && ratindex == 1
		{
			ratindex = 0
		}
	}
	else
	{
		if ratspr != spr_rateat && ratspr != spr_ratwash
		{
			ratspr = spr_ratidle
		}
	}
}
if timerwash > 0
{
	timerwash--
	if ratspr == spr_ratwash
	{
		ratspr = spr_ratwash
		ratindex += 0.1
		if ratindex > 2
		{
			ratindex = 0
		}
	}
}
if timerwash == 0
{
	if ratspr == spr_ratwash
	{
		ratindex = 0
		ratspr = spr_ratemotion
		ratindex = 1
		happytimer = 3*60
	}
}

if ratspr == spr_rateat
{
	ratindex += 0.35
	
	if ratindex > 17
	{
		ratindex = 0
		ratspr = spr_ratemotion
		ratindex = 1
		happytimer = 3*60
	}
}
if timerfood <= 15 *60 || washtimer <= 15*60
{
	if !isactive
	{
		if !audio_is_playing(sfx_ratqueue)
		{
			audio_play_sound(sfx_ratqueue,0,1)
		}
	}
	else
	{
		if audio_is_playing(sfx_ratqueue)
		{
			audio_stop_sound(sfx_ratqueue)
		}
	}
	if ratspr != spr_rateat && happytimer == 0
	{
		ratspr = spr_ratemotion
		ratindex = 0
	}
}
else
{
	if audio_is_playing(sfx_ratqueue)
	{
		audio_stop_sound(sfx_ratqueue)
	}	
}
if timerfood <= 0
{
	gameover("you forgot to feed the guy")
}

if washtimer <= 0
	gameover("you forgot to wash the guy")