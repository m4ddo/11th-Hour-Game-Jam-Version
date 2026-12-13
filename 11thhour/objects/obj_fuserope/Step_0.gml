x = obj_rope.x + (sprite_get_width(spr_rope) * obj_rope.image_xscale) - (obj_rope.fusetimer >= 60 * 29.3  && sprite_index == spr_ropefuse? sprite_get_width(spr_ropefuse) : 0)
if global.pause
{
	if audio_is_playing(sfx_fuseburn)
		audio_stop_sound(sfx_fuseburn)
	image_speed = 0
}
else
{
	image_speed = 1
}
if obj_rope.relighttimer <= 0
{
	sprite_index = spr_ropefusefire
	if !audio_is_playing(sfx_fuseburn) && !global.pause
	{
		audio_play_sound(sfx_fuseburn,0,1)
	}
	if place_meeting(x,y,obj_mouse_room)
	{
		if mouse_check_button_pressed(mb_left) && !global.pause
		{
			obj_rope.relighttimer = 60 * irandom_range(8,12)
			audio_stop_sound(sfx_fuseburn)
			audio_play_sound(sfx_fusesizzle,0,0)
		}
		
	}
}
else
{
	sprite_index = spr_ropefuse
}