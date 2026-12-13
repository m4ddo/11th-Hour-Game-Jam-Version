if !global.alldone
{
	sprite_index = spr_explodebutton
}
else
{
	sprite_index = spr_endbutton
}

if place_meeting(x,y,obj_mouse_room) && !global.componentactive && !global.pause
{
	image_blend = c_ltgray
	if mouse_check_button_pressed(mb_left)
	{
		if obj_doodadcomponent.doodadtimer != 0
		{
			if !global.alldone
			{
				gameover("you restarted")
			}
			else
			{
				room_goto(rm_win)
				audio_stop_all()
				audio_play_sound(sfx_wiseguycomplete,0,0)
				global.pause = false
				global.componentactive = false
			}
		}
	}
}
else
{
	image_blend = c_white
}