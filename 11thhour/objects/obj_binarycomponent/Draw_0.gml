

draw_sprite_ext(sprite_index,0,x,y,1,1,0,colorbutton,1)

if complete
{
	draw_sprite(spr_check,0,x + 8 -sprite_get_width(sprite_index)/2,y-sprite_get_height(sprite_index)/2)
}