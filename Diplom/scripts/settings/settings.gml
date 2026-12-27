
//
ini_open("settings")
settings = {
	fullscreen: ini_read_real( "screen", "fullscreen", 1 ),
	borderless: ini_read_real( "screen", "borderless", 1 ),
	vsync: ini_read_real( "screen", "vsync", 0 )
}
ini_close()


//
function settings_save() {
	ini_open("settings")
	ini_write_real( "screen", "fullscreen", global.settings.fullscreen )
	ini_write_real( "screen", "borderless", global.settings.borderless )
	ini_write_real( "screen", "vsync", global.settings.vsync )
	ini_close()
}

//
function screen_update_settings() {
	window_enable_borderless_fullscreen(global.settings.borderless)
	window_set_showborder(!global.settings.borderless)
	
	window_set_fullscreen(global.settings.fullscreen)
	if (!global.settings.fullscreen) {
		window_set_size( 0.75*display_get_width(), 0.75*display_get_height() )
		window_set_position( 100, 100 )
	}
	
	display_reset( 0, global.settings.vsync )
}

//
screen_update_settings()

//
function draw_settings( x0,y0, show ) {
	if (!show) {
		temp_settings = noone
		return false
	}
	if (temp_settings == noone) {
		temp_settings = variable_clone( global.settings )
	}
	
	draw_set_colour(c_black); draw_set_alpha(0.75)
	draw_rectangle( x0-300,y0-300, x0+300,y0+300, false )
	draw_set_colour(c_white); draw_set_alpha(1)
	
	var arr = struct_get_names(temp_settings)
	draw_set_valign(fa_middle)
	for (var i=0; i<array_length(arr); i++) {
		draw_set_halign(fa_right)
		draw_text( x0, y0+64*(i-(array_length(arr)-1)/2), arr[i] )
		draw_set_halign(fa_left)
		var setting = struct_get( temp_settings, arr[i] )
		var str = "off"
		if (setting) str = "on"
		var button_res = button_text( x0+100, y0+64*(i-(array_length(arr)-1)/2), {text:str} )
		if (button_res) struct_set( temp_settings, arr[i], !setting )
	}
	
	draw_set_halign(fa_middle)
	var button_res = button_text( x0, y0+64*array_length(arr)+1, {text:"применить"} )
	if (button_res) {
		global.settings = temp_settings
		temp_settings = noone
		event_handler.push( "step", screen_update_settings )
		settings_save()
	}
	draw_set_halign(fa_left); draw_set_valign(fa_top)
}
