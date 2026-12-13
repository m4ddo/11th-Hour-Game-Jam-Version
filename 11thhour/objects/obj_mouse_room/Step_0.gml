x = mouse_x
y = mouse_y

if mouse_x != prevx || mouse_y != prevy
	ismoving = true
else
	ismoving = false
	
prevx = mouse_x
prevy = mouse_y
