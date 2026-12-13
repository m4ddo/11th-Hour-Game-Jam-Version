draw_set_alpha(1)
draw_set_color(c_white)
draw_sprite_ext(spr_menuconcept,0,0,0,room_width/sprite_get_width(spr_menuconcept),room_height/sprite_get_height(spr_menuconcept),0,c_white,1)
if framevisible == 0
{
	explosionindex += 0.35
	draw_sprite_ext(spr_explosiongameover,explosionindex,0,0,room_width/sprite_get_width(spr_explosiongameover),room_height/sprite_get_height(spr_explosiongameover),0,c_white,1)
}