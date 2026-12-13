var colors = colorlist
array_resize(colors,wiresneeded)
progresscomplete = wiresneeded

var pairs = array_create_ext(wiresneeded, function(i)
{
	return [other.colorlist[i], i + 1]
})
var plugpairs = array_shuffle(pairs)

for (var i = 0; i < wiresneeded; ++i) 
{
	var wirey = lerp(250,600, i/ (wiresneeded-1))
	var color = plugpairs[i][0]
	var wireid = plugpairs[i][1]
	var wirescale = 3/wiresneeded
    array_push(list,new plug(wirey,color,wireid,wirescale))
}
var socketpairs = array_shuffle(pairs)
for (var i = 0; i < wiresneeded; ++i) 
{
	var sockety = lerp(250,600, i/ (wiresneeded-1))
	var color = socketpairs[i][0]
	var wireid = socketpairs[i][1]
	var wirescale = 3/wiresneeded
    array_push(socketlist,new socket(sockety,color,wireid,wirescale))
}
