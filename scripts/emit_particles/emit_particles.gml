function emit_particles(_x, _y, _duration,_particle, _follow = noone){
	
	var obj = instance_create_layer(_x, _y, "Instances", obj_particles)
	
	with (obj) {
		part_sys = part_system_create(_particle)
		part_system_position(part_sys,x,y)
		duration = _duration
		follow = _follow
		
	}
	return obj.part_sys
	
}