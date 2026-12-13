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

draw_sprite_ext(mand_sprite,mand_index,640,360,scale_m[0],scale_m[1],0,c_white,1)
draw_sprite(spr_fooddesk,0,640,420)
draw_text(200,200,string(timetillook))
draw_text(200,232,string(timetilkill))
draw_text(200,264,string(timetounlook))
draw_text(200,296,string(currentburger))
draw_text(200,328,string(currentlayer))

draw_sprite(spr_burgerbunbotbut,0,490,500)
draw_sprite(spr_cornhuskbutton,0,500 + sprite_get_width(spr_cornhuskbutton)+9,500)
draw_sprite(spr_burgerbunbottop,0,675 + sprite_get_width(spr_burgerbunbottop),500)
if point_in_rectangle(obj_mouse.x,obj_mouse.y,490 - sprite_get_width(spr_burgerbunbotbut)/2,500 - sprite_get_height(spr_burgerbunbotbut)/2,490 + sprite_get_width(spr_burgerbunbotbut)/2,500 + sprite_get_height(spr_burgerbunbotbut)/2)
{
	if mouse_check_button_pressed(mb_left)
	{
		if mand_sprite == spr_mandudesquidward && mand_index == 1
		{
			gameover("you forgot that he crashes out if he sees you making his order")
		}
		else
		{
			if currentlayer == 0
			{
				burgers[currentburger][currentlayer] = true
				if currentburger != 2
				{
					currentburger++
				}
				else
				{
					currentlayer++
					currentburger = 0
				}
				audio_play_sound(sfx_correct,0,0)
			}
			else
			{
				gameover("you forgot the order is bun corn bun")
			}
		}
	}
}
if point_in_rectangle(obj_mouse.x,obj_mouse.y,500 + sprite_get_width(spr_cornhuskbutton)+9 -sprite_get_width(spr_cornhuskbutton)/2,500 - sprite_get_height(spr_cornhuskbutton)/2,500 + sprite_get_width(spr_cornhuskbutton)+9 + sprite_get_width(spr_cornhuskbutton)/2,500+sprite_get_height(spr_cornhuskbutton)/2)
{
	if mouse_check_button_pressed(mb_left)
	{
		if mand_sprite == spr_mandudesquidward && mand_index == 1
		{
			gameover("you forgot that he crashes out if he sees you making his order")
		}
		else
		{
			if currentlayer == 1
			{
				burgers[currentburger][currentlayer] = true
				if currentburger != 2
				{
					currentburger++
				}
				else
				{
					currentlayer++
					currentburger = 0
				}
				audio_play_sound(sfx_correct,0,0)
			}
			else
			{
				gameover("you forgot the order is bun corn bun")
			}
		}
	}
}
if point_in_rectangle(obj_mouse.x,obj_mouse.y,675 + sprite_get_width(spr_burgerbunbottop) -sprite_get_width(spr_burgerbunbottop)/2,500 - sprite_get_height(spr_burgerbunbottop)/2,675 + sprite_get_width(spr_burgerbunbottop) + sprite_get_width(spr_burgerbunbottop)/2,500+sprite_get_height(spr_burgerbunbottop)/2)
{
	if mouse_check_button_pressed(mb_left)
	{
		if mand_sprite == spr_mandudesquidward && mand_index == 1
		{
			gameover("you forgot that he crashes out if he sees you making his order")
		}
		else
		{
			if currentlayer == 2
			{
				burgers[currentburger][currentlayer] = true
				if currentburger != 2
				{
					currentburger++
				}
				else
				{
					currentlayer++
					currentburger = 0
				}
				audio_play_sound(sfx_correct,0,0)
			}
			else
			{
				gameover("you forgot the order is bun corn bun")
			}
		}
	}
}
for (var i = 0; i < array_length(burgers); ++i) 
{
    draw_sprite(spr_plate,0,640-sprite_get_width(spr_fooddesk)/3 + i*150,420)
	if burgers[i][0] == true
	{
		draw_sprite(spr_bunbottom,0,640-sprite_get_width(spr_fooddesk)/3 + i*150,400)
	}
	if burgers[i][1] == true
	{
		draw_sprite(spr_cornhusk,0,640-sprite_get_width(spr_fooddesk)/3 + i*150,370)
	}
	if burgers[i][2] == true
	{
		draw_sprite(spr_buntop,0,640-sprite_get_width(spr_fooddesk)/3 + i*150,355)
	}
}