//
var gui_w = display_get_gui_width()
var gui_h = display_get_gui_height()

//
for (var i=0; i<array_length(buttons); i++) {
	if (button_text( 300, 300+50*i, buttons[i] )) buttons[i].func()
}
