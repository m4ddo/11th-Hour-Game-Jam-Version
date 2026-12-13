if !hasgrown && sizescale < 1
{
	rotangleintro += 36
}
if sizescale < 1
{
	sizescale += 0.02
}

if sizescale >= 1 && !hasgrown
{
	sizescale = 1.2
	hasgrown = true
	shake = 20
	audio_stop_sound(sfx_introwoosh)
	audio_play_sound(sfx_splat,0,0)
}
if shake > 0
{
	shake -= 0.5
}
if hasgrown
{
	if timertofade > 0
	{
		timertofade--
	}
	else
	{
		alphalogo -= 0.1
	}
}

if alphalogo <= 0
{
	room_goto(rm_menu)
}
draw_sprite_ext(spr_logo,0,640 + irandom_range(-shake,shake), 359.5 + irandom_range(-shake,shake),sizescale,sizescale,rotangleintro,c_white,alphalogo)