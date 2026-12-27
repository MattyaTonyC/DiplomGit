//
var gui_w = display_get_gui_width()
var gui_h = display_get_gui_height()

var pause_menu_prev = pause_menu


//
if (pause_menu) {
	//
	draw_set_colour(c_black); draw_set_alpha(0.5)
	draw_rectangle( 0,0, gui_w,gui_h, false )
	draw_set_alpha(0.75)
	draw_rectangle( gui_w/6-buttons_step/2,0, gui_w/3,gui_h, false )
	draw_set_colour(c_white); draw_set_alpha(1)
	
	//
	draw_set_valign(fa_middle)
	for (var i=0; i<array_length(buttons); i++) {
		if (button_text( gui_w/6, gui_h/2+buttons_step*(i-(array_length(buttons)-1)/2), buttons[i] )) buttons[i].func()
	}
	draw_set_valign(fa_top)
	
	//
	if (show_settings) draw_settings( gui_w/2,gui_h/2 )
}

// ПАУЗА
if (keyboard_check_pressed(vk_escape)) pause_menu = !pause_menu
if (pause_menu) && (!pause_menu_prev) {
	instance_deactivate_object(camera)
	instance_deactivate_layer("Instances")
	view_set_visible(0,false)
}
if (!pause_menu) && (pause_menu_prev) {
	instance_activate_object(camera)
	instance_activate_layer("Instances")
	view_set_visible(0,true)
}
pause_menu_prev = pause_menu
