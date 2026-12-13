if room == rm_game
{

	if !global.pause
		y = lerp(y, global.drawerview ? room_height- 400 - 32: 32, 0.3)
}