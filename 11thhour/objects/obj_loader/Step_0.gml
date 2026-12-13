for (var i = 0; i < array_length(ag_list); i++) 
{
	if !audio_group_is_loaded(ag_list[i])
	{
		audio_group_load(ag_list[i])
		loadedcount++
	}
}
if loadedcount >= array_length(ag_list)
{
	room_goto(rm_intro)
}