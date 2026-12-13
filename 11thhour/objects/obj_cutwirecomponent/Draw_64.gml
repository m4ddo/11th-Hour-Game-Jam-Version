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
	if !list[i].iscut
	{
		draw_sprite_ext(spr_wire,0,250,list[i].y,point_distance(250,list[i].y,1030,list[i].y)/sprite_get_width(spr_wire),list[i].scale,0,list[i].__color,1)
		if point_in_rectangle(obj_mouse.x,obj_mouse.y,250,list[i].y - (sprite_get_height(spr_wire)/2) * list[i].scale,1030,list[i].y + (sprite_get_height(spr_wire)/2) * list[i].scale)
		{
			if mouse_check_button_pressed(mb_left) && obj_mouse.helditem == "scissors" && inputbuffer == 0
			{
				list[i].iscut = true
				array_push(cutwires, list[i].id)
				audio_play_sound(sfx_cutwire,0,0)
				obj_mouse.helditem = ""
				obj_mouse.helditemspr = spr_null
				var currentpart = array_length(cutwires) -1
				if currentpart >= array_length(wirestocut) || list[i].id != wirestocut[currentpart]
				{
					gameover("you cut the wrong wire")
				}
				
			}
		}
	}
	if list[i].iscut
	{
		draw_sprite_ext(spr_cutwire,0,250 +sprite_get_width(spr_cutwire)/2 * list[i].scale,list[i].y,list[i].scale,list[i].scale,0,list[i].__color,1)
		draw_sprite_ext(spr_cutwire,0,1030-sprite_get_width(spr_cutwire) * list[i].scale,list[i].y,-list[i].scale,list[i].scale,0,list[i].__color,1)
	}
	
	draw_sprite_ext(spr_startwire,0,250,list[i].y,list[i].scale,list[i].scale,0,list[i].__color,1)
	draw_sprite_ext(spr_plug,0,1030-(sprite_get_width(spr_plug)*list[i].scale),list[i].y,list[i].scale,list[i].scale,0,c_white,1)
	draw_sprite_ext(spr_socket,0,1030,list[i].y,list[i].scale,list[i].scale,0,list[i].__color,1)
    //draw_sprite_ext(spr_startwire
}


draw_set_halign(fa_center)
draw_set_valign(fa_middle)
draw_set_font(fnt_menu)
draw_set_colour(c_white)
draw_set_alpha(1)
draw_text(1030,360,string(array_length(cutwires)) + "/" + string(array_length(wirestocut)))

for (var i = 0; i < array_length(wirestocut); ++i) 
{
    draw_text(1030,450 + i*32,string(wirestocut[i]))
}