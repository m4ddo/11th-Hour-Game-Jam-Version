if place_meeting(x,y,obj_mouse_room) && !global.componentactive && obj_doodadcomponent.doodadtimer != 0 && !global.pause
{
	colorbutton = c_ltgrey
	
	if mouse_check_button_pressed(mb_left)
	{
		inputbuffer = 10
		isactive = true
		global.componentactive = true
		audio_play_sound(sfx_componentopen,0,0)

	}
}
else
{
	colorbutton = c_white
}
if isdrawing && mouse_check_button(mb_left) && !isactive
	isdrawing = false
if obj_doodadcomponent.doodadtimer == 0
{
	colorbutton = c_ltgrey
	isactive = false
}
if isdrawing && !global.pause
{
	if spawntimer > 0
		spawntimer--
	if obj_mouse_room.ismoving
	{
		if spawntimer == 0
		{
			spawntimer = 2
			instance_create_depth(obj_mouse_room.x,obj_mouse_room.y,-800,obj_drawingmode)
		}
		if !audio_is_playing(sfx_pencildraw)
		{
			audio_play_sound(sfx_pencildraw,0,1)
		}
	}
	else
	{
		if audio_is_playing(sfx_pencildraw)
		{
			audio_stop_sound(sfx_pencildraw)
		}
	}
}

if !isdrawing
{
	if audio_is_playing(sfx_pencildraw)
	{
		audio_stop_sound(sfx_pencildraw)
	}	
}
if inputbuffer > 0 && !global.pause
{
	inputbuffer--
}