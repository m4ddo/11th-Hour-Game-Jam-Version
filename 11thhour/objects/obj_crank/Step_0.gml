
if place_meeting(x,y,obj_mouse_room) && !global.componentactive && !global.pause
{
	if mouse_check_button_pressed(mb_left)
	{

		ismousechecking = true
	}
}
if mouse_check_button_released(mb_left) || global.componentactive || !place_meeting(x,y,obj_mouse_room) || global.pause
{
	ismousechecking = false
}

if !ismousechecking && !global.pause
{
	image_index -= 0.1
	timeleft--
	audio_stop_sound(sfx_cranksfx)
}
else if !global.pause
{
	image_index += 0.3
	timeleft += 3
	audio_stop_sound(sfx_crankclose)
	if !audio_is_playing(sfx_cranksfx)
	{
		audio_play_sound(sfx_cranksfx,0,0)
	}
	if timeleft  > 37*60
	{
		timeleft = 37*60
	}
}

if timeleft < 60 * 7
{
	if !ismousechecking
	{
		if !audio_is_playing(sfx_crankclose)
		{
			audio_play_sound(sfx_crankclose,0,0)
		}
	}
}
if timeleft == 0
{
	gameover("you forgot to crank it by holding left click over the crank")
}