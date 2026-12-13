var totalseconds = ceil(global.bombtimer / 60)
var timeseconds = totalseconds mod 60
var timeminutes = totalseconds div 60

var secstr = timeseconds < 10 ? "0" + string(timeseconds) : string(timeseconds)
var minutestr = timeminutes < 10 ? "0" + string(timeminutes) : string(timeminutes)

draw_set_halign(fa_center)
draw_set_valign(fa_top)
draw_set_alpha(1)
draw_set_color(c_white)
draw_set_font(fnt_menu)
draw_text(640,32,minutestr + ":" + secstr)