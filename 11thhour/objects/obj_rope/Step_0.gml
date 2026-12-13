image_xscale = fusetimer/(60*30)
if relighttimer > 0 && !global.pause
{
	relighttimer--
}

if relighttimer == 0 && !global.pause
{
	if fusetimer > 0
		fusetimer--
}

if fusetimer == 0
{
	gameover("forgetting to put out the fuse with you mouse")
}