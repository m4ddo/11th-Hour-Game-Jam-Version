if currentpage != 0
{
	sprite_index = spr_manual_open
}
else
{
	sprite_index = spr_manual
}

if !global.componentactive && !global.pause
{
	if point_in_rectangle(mouse_x,mouse_y,x + 32 - sprite_get_width(spr_manual)/2,y - sprite_get_height(spr_manual)/2,x + sprite_get_width(spr_manual)/2,y + sprite_get_height(spr_manual)/2)
	{
		if mouse_check_button_pressed(mb_left)
		{
			if currentpage < lastpage
			{
				currentpage++
				audio_play_sound(sfx_manualflip,0,0)
			}
		}
	}

	if point_in_rectangle(mouse_x,mouse_y,x - 245 - sprite_get_width(spr_manual)/2,y - sprite_get_height(spr_manual)/2,x - 245 + sprite_get_width(spr_manual)/2,y + sprite_get_height(spr_manual)/2)
	{
		if mouse_check_button_pressed(mb_left)
		{
			if currentpage > 0
			{
				currentpage--
				audio_play_sound(sfx_manualflip,0,0)
			}
		}
	}
}

if global.componentactive
{
	currentpage = 0
}