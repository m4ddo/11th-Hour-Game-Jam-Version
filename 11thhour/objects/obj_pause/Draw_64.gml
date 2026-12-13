if !global.pause
	exit
	
if global.pause
{
	draw_set_color(c_black)
	draw_set_alpha(0.4)
	draw_rectangle(0,0,1280,720,false)
	draw_set_alpha(1)
	draw_set_color(c_white)
	draw_text_transformed(640,150, "PAUSED",2,2,0)
	
	for (var i = 0; i < array_length(optlist); ++i)
	{
		
	    draw_set_font(fnt_menu)
		draw_set_color(optlist[i]._color)
		draw_set_valign(fa_middle)
		draw_set_halign(fa_center)
		draw_text(640,360 + ((string_height(optlist[i]._text) + 8)*i),optlist[i]._text)
		if point_in_rectangle(obj_mouse.x,obj_mouse.y,640 - string_width(optlist[i]._text)/2, 360 + ((string_height(optlist[i]._text) + 8)*i) - string_height(optlist[i]._text)/2,640 + string_width(optlist[i]._text)/2,360 + ((string_height(optlist[i]._text) + 8)*i) + string_height(optlist[i]._text)/2 - 12) && !instance_exists(obj_settings)
		{
			optlist[i]._color = c_red
			if mouse_check_button_pressed(mb_left)
			{
				optlist[i].func()
			}
		}
		else
		{
			optlist[i]._color = c_white
		}
	}
}