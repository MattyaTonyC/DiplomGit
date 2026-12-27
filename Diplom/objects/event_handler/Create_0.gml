//
queque_step = []
queque_draw = []
queque_draw_gui = []

push = function( type, func ) {
	var dest = variable_instance_get(self,"queque_"+type)
	if (dest != undefined) array_push( dest, func )
}

perform = function(type) {
	var src = variable_instance_get(self,"queque_"+type)
	while (array_length(src) > 0) {
		src[0]()
		array_delete( src, 0, 1 )
	}
}
