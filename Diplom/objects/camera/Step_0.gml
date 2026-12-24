//
target_size_ex += size_step * (mouse_wheel_down() - mouse_wheel_up())
target_size_ex = clamp( target_size_ex, size_min, size_max )
if (mouse_check_button_pressed(mb_middle)) target_size_ex = 0

size_ex += (target_size_ex - size_ex) / size_smoothness
var size = power(2,size_ex)
camera_set_view_size( cam_id, w*size, h*size )

//
var target_pos = {x:0,y:0,dis:0,dir:0}
var num = 0
for (var i=0; i<array_length(target_list); i++) {
	with (target_list[i]) {
		target_pos.x += x
		target_pos.y += y
		num ++
	}
}
if (num == 0) num = 1
target_pos.x /= num
target_pos.y /= num

var mouse_influence = {
	x: w*size*mouse_weight * (device_mouse_x_to_gui(0) / display_get_gui_width() - 0.5),
	y: h*size*mouse_weight * (device_mouse_y_to_gui(0) / display_get_gui_height() - 0.5),
}
target_pos.x += mouse_influence.x
target_pos.y += mouse_influence.y

x += (target_pos.x - x) / follow_smoothness
y += (target_pos.y - y) / follow_smoothness
camera_set_view_pos( cam_id, x-w/2*size, y-h/2*size )
