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

if timetillook > 0
{
	timetillook--

}

if timetounlook > 0
{
	timetounlook--
}

if scale_m[0] != 2
{
	scale_m[0] = lerp(scale_m[0],2,0.2)
}
if scale_m[1] != 2
{
	scale_m[1] = lerp(scale_m[1],2,0.2)
}
if timetillook == 0
{
	if !addedkill
	{
		timetilkill = 15
		addedkill = true
	}
	if timetilkill > 0
	{
		timetilkill--
		
		timetounlook = 120
		if mand_sprite != spr_mandudeangryblink
		{
			scale_m[0] = 2.50
			scale_m[1] = 0.6
			mand_sprite = spr_mandudeangryblink
		}
	}
	if timetilkill == 0
	{
		if mand_sprite != spr_mandudesquidward
		{
			scale_m[0] = 0.6
			scale_m[1] = 2.50
			mand_index = 1
			mand_sprite = spr_mandudesquidward
		}
	}
}
if timetounlook == 0 && timetilkill == 0 && timetillook == 0 && addedkill
{
	timetillook = 30 * irandom_range(1,3)
	addedkill = false
	if mand_index != 0
	{
		mand_index = 0
		scale_m[0] = 5
		scale_m[1] = 0.6
	}
}

if obj_doodadcomponent.doodadtimer == 0
{
	colorbutton = c_ltgrey
	isactive = false
}


if burgers[2][0] == true && burgers[2][1] == true && burgers[2][2] == true
{
	complete = true
}