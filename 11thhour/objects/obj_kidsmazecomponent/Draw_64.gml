if !isactive
	exit


draw_sprite(spr_treasure,0,250,100)
draw_set_alpha(isactive)
draw_sprite(spr_button_close,0,1030,100)

if point_in_rectangle(obj_mouse.x,obj_mouse.y,1030-sprite_get_width(spr_button_close)/2,100-sprite_get_height(spr_button_close)/2,1030+sprite_get_width(spr_button_close)/2,100+sprite_get_height(spr_button_close)/2)
{
	if mouse_check_button_pressed(mb_left) && !global.pause
	{
		isactive = false
		global.componentactive = false
	}
}

if mouse_check_button_pressed(mb_left) && inputbuffer == 0
{
	if !hasstarted
		alarm[0] = 2
	isdrawing = true

}

if mouse_check_button_released(mb_left)
{
	isdrawing = false
}