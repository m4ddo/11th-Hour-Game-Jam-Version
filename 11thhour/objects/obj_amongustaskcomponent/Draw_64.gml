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
	draw_set_color(list[i].__color)
	if obj_mouse.iswiretask
	{
		draw_sprite_ext(spr_plug,0,obj_mouse.x,obj_mouse.y,list[i].scale,list[i].scale,0,c_white,1)
	}
	if (obj_mouse.iswiretask && obj_mouse.idwire == list[i]._id)
	{
		draw_sprite_ext(spr_wire,0,250,list[i].y,point_distance(250,list[i].y,obj_mouse.x,obj_mouse.y)/sprite_get_width(spr_wire),list[i].scale,point_direction(250,list[i].y,obj_mouse.x,obj_mouse.y),list[i].__color,1)
	}

	
	
	if point_in_rectangle(obj_mouse.x,obj_mouse.y,250,list[i].y-(sprite_get_height(spr_startwire)/2)*list[i].scale,250+sprite_get_width(spr_plug)*list[i].scale,list[i].y+(sprite_get_height(spr_startwire)/2)*list[i].scale) && !list[i].isplugged
	{
		if mouse_check_button_pressed(mb_left)
		{
			obj_mouse.iswiretask = true
			obj_mouse.idwire = list[i]._id
			obj_mouse.wirey = list[i].y
		}
	}
}

for (var i = 0; i < array_length(socketlist); ++i) 
{
	draw_set_color(socketlist[i].__color)
	if socketlist[i].isplugged
	{
		for (var j = 0; j < array_length(list); ++j)
		{
			if list[j]._id == socketlist[i].idwant
			{
				draw_sprite_ext(spr_wire,0,250,list[j].y,point_distance(250,list[j].y,1030-(((sprite_get_width(spr_socket)*1.5))*list[j].scale),socketlist[i].y)/sprite_get_width(spr_wire),socketlist[i].scale,point_direction(250,list[j].y,1030-(((sprite_get_width(spr_socket)*1.5))*list[j].scale),socketlist[i].y),list[j].__color,1)
				draw_sprite_ext(spr_plug,0,1030-(((sprite_get_width(spr_socket)*1.75))*list[j].scale),socketlist[i].y,socketlist[i].scale,socketlist[i].scale,0,c_white,1)
				break
			}
		}
	}
	draw_sprite_ext(spr_socket,0,1030,socketlist[i].y,socketlist[i].scale,socketlist[i].scale,0,socketlist[i].__color,1)
	
	if point_in_rectangle(obj_mouse.x+(sprite_get_width(spr_plug)/2)*socketlist[i].scale,obj_mouse.y,1030-(sprite_get_width(spr_socket)/2)*socketlist[i].scale,socketlist[i].y-((sprite_get_height(spr_socket)/2)*socketlist[i].scale),1030,socketlist[i].y+(sprite_get_height(spr_socket)/2)*socketlist[i].scale) && !socketlist[i].isplugged
	{
		if obj_mouse.iswiretask
		{
			socketlist[i].idgot = obj_mouse.idwire
			
			if socketlist[i].idgot == socketlist[i].idwant
			{
				socketlist[i].isplugged = true
				progress++
				audio_play_sound(sfx_wireconnect,0,0)
				for (var j = 0; j < array_length(list); ++j) 
				{
					if list[j]._id == obj_mouse.idwire
					{
						list[j].isplugged = true
						
						break
					}
				}
			}
			else
			{
				gameover("you forgot that color doesnt go with that color")
			}
			
			obj_mouse.iswiretask = false
		}
	}
	for (var j = 0; j < array_length(list); ++j) 
	{
		draw_sprite_ext(spr_startwire,0,250,list[j].y,list[j].scale,list[j].scale,0,list[j].__color,1)
	}
}

draw_set_alpha(1)