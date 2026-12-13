var colors = colorlist
array_resize(colors,wiresneeded)
wireamounts = max(1,wiresneeded div 3)
var numpool = []
for (var i = 1; i <= wiresneeded; ++i) 
{
    array_push(numpool,i)
}
numpool = array_shuffle(numpool)
wirestocut = []

for (var i = 0; i < wireamounts; ++i) 
{
	array_push(wirestocut,numpool[i])
}
for (var i = 0; i < wiresneeded; ++i) 
{
	var wirey = lerp(250,600, i/ (wiresneeded-1))
	var ___scale = 3/wiresneeded
	
	var thewire = new wires(wirey,i+1,colors[i],___scale)
	array_push(list,thewire)
}

