//
instance_create_layer( 0,0, "System", cursor )
instance_create_layer( 0,0, "System", transition )
instance_create_layer( 0,0, "System", event_handler )

//
switch (room) {
	case (r_game_end):
		game_end()
		break
	
	case (r_game_launch):
		instance_create_layer( 0,0, "System", menu_game_launch )
		break
	
	case (r_menu_main):
		instance_create_layer( 0,0, "System", menu_main )
		break
	
	default:
        instance_create_layer( 0,0, "System", menu_ingame )
	instance_create_layer( 0,0, "System", camera )
		break
}
