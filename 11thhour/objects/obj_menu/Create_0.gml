startfade = 1
candooptions = true
timertofade = 90
timerbeforefunc = 10
audio_play_sound(mus_mainmenu,10,1)
mustfade = false
functodo = function() {}
function option(_text, func, xpos = 640,ypos, _fadelong = false) constructor
{
	//sprite_index = sprite
	__text = _text
	x = xpos
	y = ypos
	actiontodo = func
	currentcolor = c_white
	fadelong = _fadelong
	// copied from obj_settings cus i couldnt bother
}
options = [
	new option("PLAY", function()
	{
		room_goto(rm_game)
		audio_stop_all()
		global.componentdifficulty = 1
		randomise()
		candooptions = false
	},
	64,224,
	true),
	new option("SETTINGS", function()
	{
		instance_create_depth(0,0,-500,obj_settings)
	},
	64,288),
	new option("CREDITS", function()
	{
		obj_credits.isactive = true
	},
	64,352),
	new option("QUIT", function()
	{
		game_end()
	},
	64,416)
]