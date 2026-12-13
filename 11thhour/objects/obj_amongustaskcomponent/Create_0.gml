complete = false
progress = 0
progresscomplete = -1
count = 0
isactive = false
list = []
socketlist = []
current_wirecolor = c_white
wiresneeded = 8
colorbutton = c_white
colorlist = [c_red,c_blue,c_yellow,c_purple,c_fuchsia,c_lime,c_maroon,c_black,c_aqua,c_dkgrey,c_navy,c_olive, c_orange, c_teal, c_silver]
colorsafter = []
function plug(_y,_color,__id, _scale = 1) constructor
{
	y = _y
	_id = __id
	__color = _color
	isplugged = false
	scale = _scale
}

function socket(_y,_color, _idwant, _scale = 1) constructor
{
	y = _y
	__color = _color
	idgot = 0
	idwant = _idwant
	isplugged = false
	scale = _scale
}

alarm[0] = 2