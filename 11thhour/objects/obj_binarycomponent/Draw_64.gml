if !isactive
	exit

draw_sprite(spr_smallcomponentbg,0,380,100)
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

draw_sprite(spr_numbercover,0,380,100)
draw_sprite(spr_codehover,0,(380+sprite_get_width(spr_smallcomponentbg)/2) - 133 + (90* currentpos),100 - 115 + sprite_get_height(spr_smallcomponentbg)/2)

for (var i = 0; i < array_length(current_code); ++i) 
{
	draw_sprite(spr_codenumbers,current_code[i],(380+sprite_get_width(spr_smallcomponentbg)/2) - 133 + (90* i),100 - 115 + sprite_get_height(spr_smallcomponentbg)/2)
}
var sx = 380+sprite_get_width(spr_smallcomponentbg)/2
var sy = 250 + sprite_get_height(spr_smallcomponentbg)/2
var slx = sx - 150
var srx = sx + 150


draw_sprite_ext(spr_buttonswitch,0,sx ,sy,1,1,0,colors[0],1)
if point_in_rectangle(obj_mouse.x,obj_mouse.y,sx-sprite_get_width(spr_buttonswitch)/2,sy-sprite_get_height(spr_buttonswitch)/2,sx+sprite_get_width(spr_buttonswitch)/2,sy+sprite_get_height(spr_buttonswitch)/2)
{
	colors[0] = c_ltgray
	if mouse_check_button_pressed(mb_left)
	{
		if current_code[currentpos] != 9
		{
			current_code[currentpos]++
			
		}
		else
		{
			current_code[currentpos] = 0
		}
		audio_play_sound(sfx_buttonpressadd,0,0)
	}
}
else
{
	colors[0] = c_white
}

draw_sprite_ext(spr_buttonleft,0,slx ,sy,1,1,0,colors[1],1)
if point_in_rectangle(obj_mouse.x,obj_mouse.y,slx-sprite_get_width(spr_buttonleft)/2,sy-sprite_get_height(spr_buttonleft)/2,slx+sprite_get_width(spr_buttonleft)/2,sy+sprite_get_height(spr_buttonleft)/2)
{
	colors[1] = c_ltgray
	if mouse_check_button_pressed(mb_left)
	{
		if currentpos != 0
		{
			currentpos--
		}
		audio_play_sound(sfx_leftbutton,0,0)
	}
}
else
{
	colors[1] = c_white
}

draw_sprite_ext(spr_buttonright,0,srx ,sy,1,1,0,colors[2],1)
if point_in_rectangle(obj_mouse.x,obj_mouse.y,srx-sprite_get_width(spr_buttonright)/2,sy-sprite_get_height(spr_buttonright)/2,srx+sprite_get_width(spr_buttonright)/2,sy+sprite_get_height(spr_buttonright)/2)
{
	colors[2] = c_ltgray
	if mouse_check_button_pressed(mb_left)
	{
		if currentpos != digitlenght-1
		{
			currentpos++
		}
		audio_play_sound(sfx_buttonright,0,0)
	}
}
else
{
	colors[2] = c_white
}