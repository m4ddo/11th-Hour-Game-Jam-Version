if !isactive
	exit


draw_sprite(spr_bigbackdrop,0,250,100)
draw_set_alpha(isactive)
draw_sprite(spr_button_close,0,1030,100)

if point_in_rectangle(obj_mouse.x,obj_mouse.y,1030-sprite_get_width(spr_button_close)/2,100-sprite_get_height(spr_button_close)/2,1030+sprite_get_width(spr_button_close)/2,100+sprite_get_height(spr_button_close)/2)
{
	if mouse_check_button_pressed(mb_left)
	{
		isactive = false
		global.componentactive = false
	}
}

for (var i = 0; i < array_length(list); ++i) 
{
	var b = list[i]
	draw_sprite_ext(b.isdead ? spr_deadbug : spr_bug, 0, b.x,b.y,1,1,0,c_white,1)
	
	if point_in_rectangle(obj_mouse.x,obj_mouse.y,b.x-sprite_get_width(spr_bug)/2,b.y-sprite_get_height(spr_bug)/2,b.x+sprite_get_width(spr_bug)/2,b.y+sprite_get_height(spr_bug)/2)
	{
		if !b.isdead
		{
			if mouse_check_button_pressed(mb_left) && inputbuffer == 0
			{
				b.isdead = true
				count++
				audio_play_sound(sfx_splat,0,0)
			}
		}
	}
}