if room = rm_game && !global.componentactive
{
	if keyboard_check_pressed(vk_escape)
	{
		global.pause = !global.pause
		if global.pause
		{
			audio_pause_all()
		}
		else
		{
			audio_resume_all()
		}
	}
}