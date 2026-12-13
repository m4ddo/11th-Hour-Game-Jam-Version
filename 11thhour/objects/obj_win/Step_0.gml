if timetomove > 0
	timetomove--
if fadeoutstuff > 0
	fadeoutstuff--
if fadeoutstuff == 0
{
	fadealpha = lerp(fadealpha,1,0.1)
	if showcreditstimer > 0
	{
		showcreditstimer--
	}
	
	if showcreditstimer == 0
	{
		creditsalpha = lerp(creditsalpha,1,0.5)
	}
}
trophypos[1] = lerp(trophypos[1],360,0.15)

if timetomove == 0
{
	trophypos[0] = lerp(trophypos[0],400,0.15)
	timeypos = lerp(timeypos,360,0.15)
}

if keyboard_check_pressed(vk_escape)
{
	audio_stop_all()
	room_goto(rm_intro)
	global.bombtimer = 60 * (60*3.5)
}