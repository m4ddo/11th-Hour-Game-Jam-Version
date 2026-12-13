complete = false
progress = 0
count = 0
isactive = false
list = []
depth = -200
alarm[0] = 2
wiresneeded = 8
colorlist = [c_red,c_blue,c_yellow,c_purple,c_fuchsia,c_lime,c_maroon,c_black,c_aqua,c_dkgrey,c_navy,c_olive, c_orange, c_teal, c_silver]
wireamounts = 0
wirestocut = []
cutwires = []
inputbuffer = 0
function wires(_y,_id,_color,_scale) constructor
{
	y = _y
	id = _id
	__color = _color
	scale = _scale
	iscut = false
}