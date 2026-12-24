//
with (movement) {
	var input = { x:0, y:0, dis:0, dir:0 }
	with (input) {
		x = keyboard_check(ord("D")) - keyboard_check(ord("A"))
		y = keyboard_check(ord("S")) - keyboard_check(ord("W"))
		dis = min( point_distance( 0,0, x,y ), 1 )
		dir = point_direction( 0,0, x,y )
	}
	
	var target_spd = {
		x: movespd * lengthdir_x( input.dis, input.dir ),
		y: movespd * lengthdir_y( input.dis, input.dir ),
		dis:0, dir:0,
	}
	target_spd.dis = min( point_distance( spd.x,spd.y, target_spd.x,target_spd.y ), acc )
	target_spd.dir = point_direction( spd.x,spd.y, target_spd.x,target_spd.y )
	
	spd.x += lengthdir_x( target_spd.dis, target_spd.dir )
	spd.y += lengthdir_y( target_spd.dis, target_spd.dir )
	
	other.x += spd.x
	other.y += spd.y
}
