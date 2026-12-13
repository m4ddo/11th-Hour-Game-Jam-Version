


draw_set_colour(c_white)

if point_in_rectangle(mouse_x,mouse_y,0,drawer_yoffset + sprite_get_height(spr_button_drawer_bg)-sprite_get_height(spr_button_close)*1.5,room_width,drawer_yoffset + sprite_get_height(spr_button_drawer_bg)+sprite_get_height(spr_button_close)*1.5) && !global.componentactive && !global.pause
{
	colordrawer = c_ltgray
	if mouse_check_button_pressed(mb_left)
	{
		isdragging = true
	}
}
else
{
	colordrawer = c_white
}


if isdragging
{
	drawer_yoffset = mouse_y - sprite_get_height(spr_button_drawer_bg)
	drawer_yoffset = clamp(drawer_yoffset, 96, 600-32)
}
if mouse_check_button_released(mb_left) && isdragging
{
	isdragging = false
}

if global.componentactive
{
	isdragging = false
}
if !global.drawerview
{
	drawer_yoffset = lerp(drawer_yoffset,96,0.3)
	isdragging = false
}
draw_set_alpha(1)
draw_sprite(spr_button_drawer_bg,0,640,drawer_yoffset)
for (var i = 0; i < array_length(list); ++i) 
{
	list[i].isactive = true
	if list[i].id == obj_mouse.helditem
	{
		list[i].isactive = false
	}
	if list[i].isactive
	{
		list[i].curcolor = c_white
		if point_in_rectangle(obj_mouse_room.x,obj_mouse_room.y,list[i].start_x-sprite_get_width(list[i].sprite_index)/2,list[i].start_y + drawer_yoffset - 96 -sprite_get_height(list[i].sprite_index)/2,list[i].start_x+sprite_get_width(list[i].sprite_index)/2,list[i].start_y + drawer_yoffset - 96 + sprite_get_height(list[i].sprite_index)/2) && drawer_yoffset > 100 && !global.pause
		{
			list[i].curcolor = c_ltgray
			
			if mouse_check_button_pressed(mb_left)
			{
				obj_mouse.helditem = list[i].id
				obj_mouse.helditemspr = list[i].sprite_index
			}
		}
		draw_sprite_ext(list[i].sprite_index,0,list[i].start_x,list[i].start_y + drawer_yoffset - 96,1,1,0,list[i].curcolor,1)
	}

}
draw_sprite_ext(spr_drawer_button,0,640,sprite_get_height(spr_button_drawer_bg) + drawer_yoffset,1,1,0,colordrawer,1)
draw_set_colour(c_white)
draw_self()