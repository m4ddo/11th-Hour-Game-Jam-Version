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
draw_sprite(spr_microwavebg,0,640-64,360)
if hasfood
{
	draw_sprite(spr_ramen,0,640-64+irandom_range(-shakelittle,shakelittle),360+irandom_range(-shakelittle,shakelittle))
}
draw_sprite(spr_microwave,isopen,640-64,360)
draw_sprite_ext(spr_forkbutton,0,640+180,410,1,1,0,hoverbutton,1)
draw_sprite(spr_microwavetextbg,0,640+180,250)
draw_set_font(fnt_menu)
draw_set_colour(c_red)
draw_set_halign(fa_center)
draw_set_valign(fa_middle)
var totalseconds = ceil(microwavetimer / 60)
var timeseconds = totalseconds mod 60
var timeminutes = totalseconds div 60

var secstr = timeseconds < 10 ? "0" + string(timeseconds) : string(timeseconds)
var minutestr = string(timeminutes)
draw_text(640+180,255,minutestr + ":" + secstr)
hoverbutton = c_white
if point_in_rectangle(obj_mouse_room.x,obj_mouse_room.y,640+180-sprite_get_width(spr_forkbutton)/2,410-sprite_get_height(spr_forkbutton)/2,640+180+sprite_get_width(spr_forkbutton)/2,410+sprite_get_height(spr_forkbutton)/2)
{
	hoverbutton = c_ltgray
	if mouse_check_button_pressed(mb_left)
	{
		if !hasfood
		{
			gameover("you forgot to put food in there")
		}
		else if !isopen
		{
			if !microwaving
			{
				audio_play_sound(sfx_microwavebeep,0,0)
			}
			microwaving = true
			
		}
		else if isopen
		{
			gameover("you forgot to close the microwave door")
		}
	}
}
if point_in_rectangle(obj_mouse_room.x,obj_mouse_room.y,640-64-sprite_get_width(spr_microwave)/2,360-sprite_get_height(spr_microwave)/2,640-64+sprite_get_width(spr_microwave)/2,360+sprite_get_height(spr_microwave)/2)
{
	if mouse_check_button_pressed(mb_left)
	{
		if !microwaving
		{ 
			if obj_mouse.helditem == ""
			{
				audio_play_sound((isopen ? sfx_microwaveopen : sfx_microwaveclose),0,0)
				isopen = !isopen
			}
			if obj_mouse.helditem == "ramen"
			{
				if isopen && !hasfood
				{
					audio_play_sound(sfx_correct,0,0)
					hasfood = true
					obj_mouse.helditem = ""
					obj_mouse.helditemspr = spr_null
				}
			}
		}
	}
}