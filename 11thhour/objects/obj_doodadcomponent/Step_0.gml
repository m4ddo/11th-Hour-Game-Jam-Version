if doodadtimer > 0 && !global.pause
{
	doodadtimer--
	sprite_index = spr_doodadcomponenton
}
if doodadtimer == 0
{
	global.componentactive = false
	if sprite_index != spr_doodadcomponentoff
	{
		sprite_index = spr_doodadcomponentoff		
		audio_play_sound(sfx_powerout,0,0)
	}
	if place_meeting(x,y,obj_mouse_room) && !global.pause
	{
		if obj_mouse.helditem == "fuse"
		{
			obj_mouse.helditem = ""
			obj_mouse.helditemspr = spr_null
			doodadtimer = (25 + irandom_range(5,15)) * 60
			audio_play_sound(sfx_powerup,0,0)

		}
	}
}