draw_set_alpha(1)
draw_set_color(c_white)
if helditemspr != spr_null
{
	draw_sprite(helditemspr,0,pausepos[0],pausepos[1])
}
if helditem != ""
{
	if mouse_check_button_pressed(mb_right)
	{
		helditem = ""
		helditemspr = spr_null
	}
}