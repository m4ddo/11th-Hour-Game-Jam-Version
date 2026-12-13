draw_set_alpha(1)
draw_set_colour(c_white)
//draw_sprite_tiled(spr_settningsbg,0,0,0)
draw_set_color(c_black)
draw_rectangle(0,0,1280,720,false)
draw_set_colour(c_white)
draw_set_valign(fa_middle)
draw_set_halign(fa_center)
draw_text(640,280,"fullscreen")
draw_sprite_ext(spr_buttonoption,global.fullscreen,700 + string_width("fullscreen")/2,280,1,1,0,buttonfullscreencolor,1)

if point_in_rectangle(device_mouse_x_to_gui(0),device_mouse_y_to_gui(0),700 + string_width("fullscreen")/2-sprite_get_width(spr_buttonoption)/2,280-sprite_get_height(spr_buttonoption)/2,700 + string_width("fullscreen")/2+sprite_get_width(spr_buttonoption)/2,280+sprite_get_height(spr_buttonoption)/2)
{
	buttonfullscreencolor = c_ltgray
	if mouse_check_button_pressed(mb_left)
	{
		global.fullscreen = !global.fullscreen
		save_settings()
	}
}
else
{
	buttonfullscreencolor = c_white
}
draw_set_colour(backcolor)

draw_text(640,576,"back")

if point_in_rectangle(device_mouse_x_to_gui(0),device_mouse_y_to_gui(0),640-string_width("back")/2,576-string_height("back")/2,640+string_width("back")/2,576+string_height("back")/2)
{
	backcolor = c_red
	if mouse_check_button_pressed(mb_left)
	{
		instance_destroy()
	}
}
else
{
	backcolor = c_white
}