if startfade > 0 && candooptions 
{
	startfade -= 0.1
}
if obj_credits.isactive || instance_exists(obj_settings)
{
	candooptions = false
}
else
{
	candooptions = true
}