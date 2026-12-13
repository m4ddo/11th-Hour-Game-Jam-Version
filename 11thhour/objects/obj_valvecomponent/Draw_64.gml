if !isactive
	exit

draw_set_color(c_green)
draw_set_alpha(0.7 * isactive)
draw_rectangle(380,100,900,620,false)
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

draw_sprite_ext(spr_valve,hasvalve,640,360,1,1,valveangle,c_white,1)

if !valvedone
{
	if point_in_rectangle(obj_mouse.x,obj_mouse.y,640-sprite_get_width(spr_valve)/2,360 - sprite_get_height(spr_valve)/2,640+sprite_get_width(spr_valve)/2,360 + sprite_get_height(spr_valve)/2)
	{
		if mouse_check_button_pressed(mb_left) && hasvalve
		{
			isdraggingvalve = true
		}
	}
}
