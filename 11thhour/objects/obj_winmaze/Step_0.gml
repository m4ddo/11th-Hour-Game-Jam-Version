if place_meeting(x,y,obj_mouse_room) && obj_kidsmazecomponent.isactive && obj_kidsmazecomponent.isdrawing && obj_kidsmazecomponent.hasstarted
{
	obj_kidsmazecomponent.complete = true
	if !obj_kidsmazecomponent.isawinner
	{
		obj_kidsmazecomponent.isawinner = true
		repeat 40
		{
			instance_create_depth(room_width/2,720,-1000,obj_confetti)
		}
		audio_play_sound(sfx_wiseguycomplete,0,0)
	}
	
}