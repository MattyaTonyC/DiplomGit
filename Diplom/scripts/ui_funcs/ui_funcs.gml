
//
function button_text( x0,y0, struct={}, on_gui=true ) {
	var mx = mouse_x
	var my = mouse_y
	if (on_gui) {
		mx = device_mouse_x_to_gui(0)
		my = device_mouse_y_to_gui(0)
	}
	
	//
	var text = ""
	if (struct_exists(struct,"text")) text = struct.text
	var size = 1
	if (struct_exists(struct,"size")) size = struct.size
	var w = size * string_width(text)
	var h = size * string_height(text)
	
	//
	var marg = 2
	var ha = draw_get_halign() / 2
	var va = draw_get_valign() / 2
	var inside = point_in_rectangle( mx,my, x0-marg-w*ha, y0-marg-h*va, x0+marg+w*(1-ha), y0+marg+h*(1-va) )
	var click = mouse_check_button_pressed(mb_left)
	
	//
	var col = c_gray
	if (inside) col = c_white
	
	draw_set_colour(col)
	draw_text_transformed( x0,y0, text, size,size, 0 )
	draw_set_colour(c_white)
	
	//
	var res = false
	if (inside && click) res = true
	return res
}
