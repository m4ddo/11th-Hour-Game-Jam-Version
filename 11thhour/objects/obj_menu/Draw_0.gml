

draw_set_alpha(1)
draw_set_colour(c_black)
draw_set_font(fnt_menu)
var strh = string_height("SETTINGS")
var strw = string_width("SETTINGS")
draw_set_alpha(0.3)
var offsetmain = 150
draw_rectangle(32,224 - strh + offsetmain, 32 + strw + 64, 416 + strh/2 + 16 + offsetmain,false)
draw_set_alpha(1)
for (var i = 0; i < array_length(options); ++i) 
{
	var obj = options[i]
	
	draw_set_halign(fa_left)
	draw_set_valign(fa_middle)
	draw_set_font(fnt_menu)
	
	draw_set_colour(obj.currentcolor)
	draw_text(obj.x,obj.y + offsetmain,obj.__text)
	var sizew = string_width(obj.__text)
	var sizeh = string_height(obj.__text)
	
	obj.currentcolor = c_white
	if point_in_rectangle(mouse_x,mouse_y,obj.x,obj.y + offsetmain-sizeh/2,obj.x+sizew,obj.y + offsetmain+sizeh/2) && candooptions 
	{
		obj.currentcolor = c_red
		
		if mouse_check_button_pressed(mb_left)
		{
			functodo = obj.actiontodo
			functodo()
		}
	}
}
draw_set_alpha(startfade)
draw_rectangle_colour(0,0,room_width,room_height,c_black,c_black,c_black,c_black,false)
