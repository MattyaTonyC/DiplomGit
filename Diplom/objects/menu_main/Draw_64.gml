//
var gui_w = display_get_gui_width()
var gui_h = display_get_gui_height()

// фон
draw_set_colour(background_col)
draw_rectangle( 0,0, gui_w,gui_h, false )
draw_set_colour(c_white)

// кнопки меню
draw_set_valign(fa_middle)
for (var i=0; i<array_length(buttons); i++) {
	var button_res = button_text( gui_w/6, gui_h/2+buttons_step*(i-(array_length(buttons)-1)/2), buttons[i] )
	if (button_res) buttons[i].func()
}
draw_set_valign(fa_top)

// настройки
if (keyboard_check_pressed(vk_tab)) show_settings = !show_settings
if (show_settings) draw_settings( gui_w/2,gui_h/2 )

//
if (keyboard_check_pressed(vk_escape)) transition.target = r_game_end
