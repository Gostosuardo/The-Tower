if part_sys != undefined and duration != undefined{ 
	if follow != noone{
		x = follow.x
		y = follow.y
	}
	part_system_position(part_sys,x,y)
	duration -=1
	if duration < 0 {
		instance_destroy()
	}

}