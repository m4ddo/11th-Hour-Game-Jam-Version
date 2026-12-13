function angle_lerp(value, target, s)
{
	var diff = angle_difference(target, value)
	return value + diff * s
}

function gameover(reason = "i thought it was funny")
{
	room_goto(rm_gameoverintro)
	global.reasondied = reason
	global.componentactive = false
	global.pause = false
	global.drawerview = false
	global.bombtimer = 60 * (60*3.5)
}

function alldone()
{
	var gamestocheck = [obj_amongustaskcomponent,obj_binarycomponent,obj_bugcomponent,obj_cutwirecomponent,obj_kidsmazecomponent,obj_microwavecomponent,obj_wisecomponent,obj_corncomponent]
	
	for (var i = 0; i < array_length(gamestocheck); ++i) 
	{
	    var obj = gamestocheck[i]
		
		if instance_exists(obj) && !obj.complete
		{
			return false
		}
	}
	return true
}