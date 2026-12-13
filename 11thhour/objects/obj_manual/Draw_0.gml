draw_set_color(c_white)
draw_set_alpha(1)
draw_sprite(sprite_index,0,x,y)
/*
draw_set_alpha(0.3)
draw_set_color(c_red)
draw_rectangle(x + 32 - sprite_get_width(spr_manual)/2,y - sprite_get_height(spr_manual)/2,x + sprite_get_width(spr_manual)/2,y + sprite_get_height(spr_manual)/2,false)

draw_set_alpha(0.3)
draw_set_color(c_red)
draw_rectangle(x - 245 - sprite_get_width(spr_manual)/2,y - sprite_get_height(spr_manual)/2,x - 245 + sprite_get_width(spr_manual)/2,y + sprite_get_height(spr_manual)/2,false)
*/

if currentpage == 1
{
	draw_sprite(spr_plugwiretut,0,x - 245,y)
	var obj = obj_cutwirecomponent
	var totalwires = array_length(obj.wirestocut)
	
	if totalwires > 0 && !obj_cutwirecomponent.complete
	{
		var index =  min(array_length(obj.cutwires), totalwires -1)
		var color_index = obj.wirestocut[index] - 1
		
		if color_index >= 0 && color_index < array_length(obj.colorlist)
		{
			draw_sprite_ext(spr_wirecuttut,0,x,y,1,1,0,obj.colorlist[color_index],1)
		}
	}
	if obj_cutwirecomponent.complete
		draw_sprite(spr_done,0,x,y)
	
}
if currentpage == 2
{
	draw_sprite(spr_lawnmowertut,0,x - 245,y)

	draw_sprite(spr_tut_corn,0,x,y)
}
if currentpage == 3
{
	draw_sprite(spr_tut_cockroach,0,x,y)
	draw_sprite(spr_tutfuse,0,x-245,y)
}

if currentpage == 4
{

	draw_set_halign(fa_center)
	draw_set_valign(fa_middle)
	draw_set_font(fnt_comicsanssmall)
	draw_set_colour(c_black)
	draw_text(x - 245,y-50,"the code is")
	var c = obj_binarycomponent

	if array_length(c.neededcode) > 0
	{
		draw_set_font(fnt_menu)
		draw_set_colour(c_green)
		draw_text(x - 245,y,string(c.neededcode[0]) + string(c.neededcode[1])+string(c.neededcode[2]) + string(c.neededcode[3]))
	}
	draw_set_font(fnt_comicsanssmall)
	draw_set_colour(c_black)
	draw_text(x - 245,y+45,"Brah")	
	draw_sprite(spr_wisemanual,0,x,y)
}
if currentpage == 5
{
	draw_sprite(spr_microtut2,0,x,y)
	draw_sprite(spr_microtut1,0,x-245,y)
}

if currentpage == 6
{
	draw_sprite(spr_rattut,0,x,y)
	draw_sprite(spr_explodetut,0,x-245,y)
}
