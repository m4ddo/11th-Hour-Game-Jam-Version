componentalpha = lerp(componentalpha,global.componentactive-0.4,0.4)

if keyboard_check_pressed(vk_f6)
{
	room_goto(rm_intro)
	global.componentactive = false
	global.pause = false
	global.drawerview = false
	global.bombtimer = 60 * (60*3.5)
}

if keyboard_check_pressed(vk_f7)
{
	room_goto(rm_win)
	global.componentactive = false
	global.pause = false
	global.drawerview = false
}
global.alldone = alldone()

if room == rm_game
{
	if global.componentactive
	{
		global.drawerview = false
	}
	if !global.componentactive && !global.pause
	{
		if keyboard_check_pressed(ord("S"))
		{
			global.drawerview = true
		}
		if keyboard_check_pressed(ord("W"))
		{
			global.drawerview = false
		}
	}
}

if window_get_fullscreen() != global.fullscreen
	window_set_fullscreen(global.fullscreen)


audio_group_set_gain(ag_sfx,global.sfxvolume)
audio_group_set_gain(ag_music,global.musicvolume)
audio_set_master_gain(0,global.mastervolume)