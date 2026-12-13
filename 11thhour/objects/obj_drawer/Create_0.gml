drawer_yoffset = 96
colordrawer = c_white
isdragging = false

function item(_x,_y,spr,_id) constructor
{
	start_x = _x
	start_y = _y
	sprite_index = spr
	id = _id
	isactive = true
	curcolor = c_white
}

list = [new item(160,544,spr_scissors,"scissors"),
new item(448,576,spr_fuseitem,"fuse"),
new item(672,576,spr_wisepuz_1, "wise1"),
new item(928,576,spr_wisepuz_2, "wise2"),
new item(1152,576,spr_ramenitem, "ramen")]