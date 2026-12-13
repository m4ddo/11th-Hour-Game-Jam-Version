if !global.pause
	global.bombtimer--

if global.bombtimer <= 0
{
	gameover("you ran out of time")
}