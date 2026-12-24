//
var gui_w = display_get_gui_width()
var gui_h = display_get_gui_height() 

//
draw_set_halign(fa_center); draw_set_valign(fa_middle)
draw_text( gui_w/2, gui_h/2, text )
draw_set_halign(fa_left); draw_set_valign(fa_top)

//
timer --
if (timer <= 0) transition.target = room_next(room)
