
var PT = ((place_meeting(x + 1, y, obj_passLeft) and dashDir = 1) or (place_meeting(x -1, y, obj_passRight) and dashDir = -1))
		//PT = passthru

if dashDir != 0 
{
		
	startX = x
	var box = instance_place(x + dashDir * 32, y, obj_box)
		if box != noone
		{
			box.dashDir = dashDir
		}
	
	var elapdist = 0 //elaped distance
	
	while !place_meeting(x + dashDir, y, global.collidibles_x) //nx = new x
	{
		
		
		if (place_meeting(x + 1, y, obj_passLeft) and dashDir = 1) or (place_meeting(x -1, y, obj_passRight) and dashDir = -1)
		{
			break;
		}
		var hitInst = instance_place(x + dashDir, y, obj_wallBreak)
		if hitInst != noone
		{
			instance_destroy(hitInst);
			
		}
		
		x += dashDir
		elapdist += 1
		
		
		
		
		
		
		if elapdist > 1000 {
			x = 256;
			y = 256;
			break;
		} //pra caso ande pra fora da torre
		
		
		
		
	}
	
	
	
	endX = x
	
	
	dash_trail(startX, endX);
	
	if elapdist > 0 //se realmente deu dash
	{
		
		
		audio_play_sound(snd_impact, 1, false, 1, 0, random_range(0.75, 1.5))
		
		//if place_meeting(x + dashDir, y, obj_wall)
		//{
		//	emit_particles(x + dashDir * 16, y, 100, prt_wall)
		//}
		
		var hit = instance_place(endX + dashDir, y, obj_wallBreak)
		if (hit != noone)
		{
		    instance_destroy(hit)
		    
		}
		
		
	}
	dashDir = 0
}



if moveUp = true
{
	var box = instance_place(x, y - 32, obj_box)
	if box != noone
	{
		box.moveUp = true
	}
		
	var elapdist = 0 //elaped distance
		
	startY = y
		
	while !place_meeting(x, y - 1, global.collidibles_up) //nx = new x
	{
		y -= 1
		elapdist += 1
			
						
		
		
		
		if elapdist > 1000 
		{
			x = 256;
			y = 256;
			break;
		} //pra caso ande pra fora da torre
	}
	
		
	endY = y
		
	dash_trail_y(startY, endY);
		
	if elapdist > 0
	{
		
			
		audio_play_sound(snd_impact, 1, false, 1, 0, random_range(0.75, 1.5))
		
		var hit = instance_place(x, endY - 1, obj_wallBreak)
		if (hit != noone)
		{
			instance_destroy(hit)
		    
		}
		
	}
	moveUp = false
}