if !isactive
	exit

draw_sprite(spr_smallcomponentbg,0,380,100)
draw_set_alpha(isactive)
draw_sprite(spr_button_close,0,900,100)

if point_in_rectangle(obj_mouse.x,obj_mouse.y,900-75,100-75,900+75,100+75)
{
	if mouse_check_button_pressed(mb_left)
	{
		isactive = false
		global.componentactive = false
	}
}
var sx = 380+sprite_get_width(spr_smallcomponentbg)/2 
var sy = 250 + sprite_get_height(spr_smallcomponentbg)/2
draw_sprite_ext(spr_meterlawn,0,sx-sprite_get_width(spr_meterlawn)/2,sy,(lawnmowertimer/1200),1,0,c_white,1)
draw_sprite(spr_meterlawnmeterererer,0,clamp((sx-(sprite_get_width(spr_meterlawn)/2))+ sprite_get_width(spr_meterlawn)*(lawnmowertimer/1200),sx-sprite_get_width(spr_meterlawn)/2 + sprite_get_width(spr_meterlawnmeterererer)/2,sx+sprite_get_width(spr_meterlawn)/2 - sprite_get_width(spr_meterlawnmeterererer)/2),sy+sprite_get_height(spr_meterlawn)/2)
draw_sprite(spr_meterlawncover,0,sx-sprite_get_width(spr_meterlawn)/2,sy)
if !isdraggingpully
{
	pullpos = [lerp(pullpos[0],pullposog[0],0.3),lerp(pullpos[1],pullposog[1],0.3)]
	pullangle = angle_lerp(pullangle,0,0.4)
}
if isdraggingpully
{
	pullpos = [obj_mouse.x,obj_mouse.y]
	pullangle = angle_lerp(pullangle,point_direction(pullposog[0],pullposog[1],pullpos[0],pullpos[1])+90,0.4)
}
draw_sprite(spr_valve,0,pullposog[0],pullposog[1])
draw_sprite_ext(spr_lawnwire,0,pullposog[0],pullposog[1],point_distance(pullposog[0],pullposog[1],pullpos[0],pullpos[1])/sprite_get_width(spr_lawnwire),1,point_direction(pullposog[0],pullposog[1],pullpos[0],pullpos[1]),c_white,1)
draw_sprite_ext(spr_pully,0,pullpos[0],pullpos[1],1,1,pullangle,c_white,1)

if !isdraggingpully
{
	if point_in_rectangle(obj_mouse.x,obj_mouse.y,pullposog[0]-sprite_get_width(spr_pully)/2,pullposog[1],pullposog[0]+sprite_get_width(spr_pully)/2,pullposog[1]+sprite_get_height(spr_pully))
	{
		if mouse_check_button_pressed(mb_left)
		{
			isdraggingpully = true
		}
	}
}

if !mouse_check_button(mb_left)
{
	isdraggingpully = false
}

if point_distance(pullposog[0],pullposog[1],pullpos[0],pullpos[1]) > 400
{
	isdraggingpully = false
	lawnmowertimer += 120
	audio_play_sound(sfx_pullback,0,0)
	if lawnmowertimer > 1200
		lawnmowertimer = 1200
}
if point_distance(pullposog[0],pullposog[1],pullpos[0],pullpos[1]) > 25
{
	if !audio_is_playing(sfx_pull)
	{
		audio_play_sound(sfx_pull,0,1)
	}
}
else
{	
	if audio_is_playing(sfx_pull)
	{
		audio_stop_sound(sfx_pull)
	}
}