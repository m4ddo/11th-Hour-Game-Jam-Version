
x = device_mouse_x_to_gui(0)
y = device_mouse_y_to_gui(0)
roompos[0] = mouse_x
roompos[1] = mouse_y
if !global.pause
{
	pausepos[0] = x
	pausepos[1] = y
}

if !mouse_check_button(mb_left)
{
	if iswiretask
	{
		iswiretask = false
	}
}
