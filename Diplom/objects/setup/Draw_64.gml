//
if (keyboard_check_pressed(vk_f1)) global.show_debug = !global.show_debug
if (global.show_debug) {
	draw_set_colour(c_yellow); draw_set_alpha(0.75)
	draw_text_transformed(0,0,room,0.25,0.25,0)
	draw_set_colour(c_white); draw_set_alpha(1)
}
