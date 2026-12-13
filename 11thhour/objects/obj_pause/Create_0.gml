depth = -15000
global.pause = false

function options(__text,_func) constructor
{
	func = _func
	_text = __text
	_color  = c_white
}

optlist = [
new options("RESUME",
function()
{
	global.pause = false
	audio_resume_all()
}),
new options("SETTINGS",
function()
{
	instance_create_depth(0,0,-15001,obj_settings)
}),
new options("BACK",
function()
{
	global.componentactive = false
	global.pause = false
	global.drawerview = false
	audio_stop_all()
	room_goto(rm_intro)
})]