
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



var sx = 640
var sy = 100 + sprite_get_height(spr_smallcomponentbg)/2

draw_sprite(spr_wisepuz_1,puzzlepoop[0],sx+68-sprite_get_width(spr_wisepuz_1)/2,sy)
draw_sprite(spr_wisepuz_2,puzzlepoop[1],sx+sprite_get_width(spr_wisepuz_2)/2,sy)
var puzx1 = sx-sprite_get_width(spr_wisepuz_1)/2
var puzx2 = sx+sprite_get_width(spr_wisepuz_2)/2
var pw1 = sprite_get_width(spr_wisepuz_1)/2
var pw2 = sprite_get_width(spr_wisepuz_2)/2
if buffercheck == 0 && point_in_rectangle(obj_mouse_room.x,obj_mouse_room.y,puzx1 - pw1, sy - sprite_get_height(spr_wisepuz_1)/2,puzx1 + pw1, sy + sprite_get_height(spr_wisepuz_1)/2)
{
	if mouse_check_button_pressed(mb_left)
	{
		if obj_mouse.helditem == "wise1" && puzzlepoop[0] == true
		{
			puzzlepoop[0] = false
			obj_mouse.helditem = ""
			obj_mouse.helditemspr = spr_null
			audio_play_sound(sfx_placepuzzle,0,0)
		}
	}
}
if buffercheck == 0 && point_in_rectangle(obj_mouse_room.x,obj_mouse_room.y,puzx2 - pw2, sy - sprite_get_height(spr_wisepuz_2)/2,puzx2 + pw2, sy + sprite_get_height(spr_wisepuz_2)/2)
{
	if mouse_check_button_pressed(mb_left)
	{
		if obj_mouse.helditem == "wise2" && puzzlepoop[1] == true
		{
			puzzlepoop[1] = false
			obj_mouse.helditem = ""
			obj_mouse.helditemspr = spr_null
			audio_play_sound(sfx_placepuzzle,0,0)
		}
	}
}