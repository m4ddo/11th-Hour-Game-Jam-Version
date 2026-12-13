if !isactive
	exit

draw_sprite(spr_ratmodebg,0,380,100)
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

draw_set_alpha(1)
draw_set_colour(#306230)
draw_sprite(spr_metericon,0,448,160)
draw_sprite(spr_metericon,1,448,224)
draw_rectangle(480,160-16,896, 160+16,false)
draw_rectangle(480,224-16,896, 224+16,false)

draw_set_colour(#9bbc0f)
draw_rectangle(480,160-16,480 + ((416) * (timerfood/(55*60))), 160+16,false)
draw_rectangle(480,224-16,480 + ((416) * (washtimer/(45*60))), 224+16,false)

draw_sprite(ratspr,ratindex,640+32,360)

draw_sprite_ext(spr_eatbutton,0,544,544,1,1,0,colorss[0],1)

if point_in_rectangle(obj_mouse_room.x,obj_mouse_room.y,544-sprite_get_width(spr_eatbutton)/2,544-sprite_get_height(spr_eatbutton)/2,544+sprite_get_width(spr_eatbutton)/2,544+sprite_get_height(spr_eatbutton)/2)
{
	colorss[0] = c_ltgray
	if mouse_check_button_pressed(mb_left)
	{
		ratspr = spr_rateat
		ratindex = 0
		timerfood = 55 * 60
		if audio_is_playing(sfx_chewrat)
		{
			audio_stop_sound(sfx_chewrat)
			audio_play_sound(sfx_chewrat,0,0)
		}
		else
		{
			audio_play_sound(sfx_chewrat,0,0)
		}
	}
}
else
{
	colorss[0] = c_white
}

draw_sprite_ext(spr_cleanbutton,0,768,544,1,1,0,colorss[1],1)

if point_in_rectangle(obj_mouse_room.x,obj_mouse_room.y,768-sprite_get_width(spr_cleanbutton)/2,544-sprite_get_height(spr_cleanbutton)/2,768+sprite_get_width(spr_cleanbutton)/2,544+sprite_get_height(spr_cleanbutton)/2)
{
	colorss[1] = c_ltgray
	if mouse_check_button_pressed(mb_left)
	{
		ratspr = spr_ratwash
		ratindex = 0
		washtimer = 45 * 60
		timerwash = 5*60
		if audio_is_playing(sfx_washsfx)
		{
			audio_stop_sound(sfx_washsfx)
			audio_play_sound(sfx_washsfx,0,0)
		}
		else
		{
			audio_play_sound(sfx_washsfx,0,0)
		}
	}
}
else
{
	colorss[1] = c_white
}