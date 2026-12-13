if timeuntilexplode > 0
{
	timeuntilexplode--
}

if timeuntilexplode == 0
{
	if !hasplayedaudio
	{
		hasplayedaudio = true
		audio_play_sound(sfx_gameover,0,0)
	}
	if explosiontime > 0
	{
		explosiontime--
		if framevisible > 0
		{
			framevisible--
		}
	}
}
if inputbuffer > 0
{
	inputbuffer--
}
if keyboard_check_pressed(vk_anykey) && inputbuffer == 0
{
	audio_stop_all()
	room_goto(rm_gameover)
}
if explosiontime == 0
{
	audio_stop_all()
	room_goto(rm_gameover)
}	