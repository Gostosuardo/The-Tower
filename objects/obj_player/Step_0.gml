//Get inputs
getControls();
var PT = ((place_meeting(x + 1, y, obj_passLeft) and dashDir = 1) or (place_meeting(x -1, y, obj_passRight) and dashDir = -1))
		//PT = passthru


if dashKeyBuffered and dashDir != 0 and !place_meeting(x + dashDir, y, global.collidibles_x) and !PT
{
	
	
	
	image_xscale = dashDir
	
	startX = x
	
	var elapdist = 0 //elaped distance
	
	while !place_meeting(x + dashDir, y, global.collidibles_x) //nx = new x
	{
		var box = instance_place(x + dashDir * 32, y, obj_box)
		if box != noone
		{
			box.dashDir = dashDir
		}
		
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
		
		
		if place_meeting(x, y, obj_spike)
		{
			die()
			break;
		}
		
		
		
		if elapdist > 3000 {
			die()
			break;
		} //pra caso ande pra fora da torre
		
		
		
		
	}
	
	
	
	endX = x
	
	
	dash_trail(startX, endX);
	
	if elapdist > 0 //se realmente deu dash
	{
		
		dashKeyBuffered = false
		dashKeyBufferTimer = -1
		jumpKeyBufferTimer = -1
		jumpKeyBuffered = false
		
		
		c_hsdur = hsdur
		yspd = 0
		
		audio_play_sound(snd_impact, 1, false, 1, 0, random_range(0.75, 1.5))
		
		//if place_meeting(x + dashDir, y, global.collidibles_x)
		//{ 
		//	var dir = 0
		//	if dashDir = 1 {dir =0}
		//	if dashDir = -1 {dir = 180}
		//	var part = emit_particles(x + dashDir * 16, y, 100, prt_wall)
		//	part_system_angle(part, dir)
		//}
		
		var hit = instance_place(endX + dashDir, y, obj_wallBreak)
		if (hit != noone)
		{
		    instance_destroy(hit)
		    
		}
		
	}
}

#region
//X movement
	//Direction
	//moveDir = rightKey - leftKey;

	//Get xspd
	//xspd = moveDir * moveSpd;

	//X collision
	//var _subPixel = .5;
	//if place_meeting(x + xspd, y, obj_wall)
	//{
	//	//Scoot up to wall precisely
	//	var _pixelCheck = _subPixel * sign(xspd);
	//	while !place_meeting(x + _pixelCheck, y, obj_wall)
	//	{
	//		x += _pixelCheck;
	//	}
	
	//	//Set xspd to zero to "collide"
	//	xspd = 0;
	//}

	//Move 
	//x += xspd
#endregion

//Y Movement
	//Gravity
	if yspd <= termVel and c_hsdur < 0
	{
		yspd += grav;
	}
	
	c_hsdur --
	////Cap falling speed
	//if yspd > termVel { yspd = termVel; };

	//Jump
	if jumpKeyBuffered and place_meeting(x, y + 1, global.collidibles_fall)
	{
		
		
		var elapdist = 0 //elaped distance
		
		startY = y
		
		while !place_meeting(x, y - 1, global.collidibles_up) //nx = new x
		{
			var box = instance_place(x, y - 32, obj_box)
			if box != noone
			{
				box.moveUp = true
			}
			
			y -= 1
			elapdist += 1
			
			
						
			if place_meeting(x, y, obj_spike)
			{
				die()
				break;
			}
			var floorStop = instance_place(x, y - 1, obj_floorTransWall)
			if floorStop != noone
			{
				with floorStop 
				{
					instance_destroy()
				}
				break;
			}
		
			if elapdist > 3000 
			{
				die()
				break;
			} //pra caso ande pra fora da torre
		}
		c_hsdur = hsdur
		
		endY = y
		
		dash_trail_y(startY, endY);
		
		if elapdist > 0
		{
			jumpKeyBufferTimer = -1
			jumpKeyBuffered = false
			dashKeyBuffered = false;
			dashKeyBufferTimer = -1;
			
			audio_play_sound(snd_impact, 1, false, 1, 0, random_range(0.75, 1.5))
			
			//if place_meeting(x, y - 1, global.collidibles_up)
			//{ 
			//	var part = emit_particles(x, y - 16, 100, prt_wall)
			//	part_system_angle(part, 90)
			//}
		
			
		
			var hit = instance_place(x, endY - 1, obj_wallBreak)
			if (hit != noone)
			{
			    instance_destroy(hit)
		    
			}
		
		}
	}

	//Y collision
	var _subPixel = .5;
	if place_meeting(x, y + yspd, global.collidibles_fall)
	{
		//Scoot up to the wall precisely
		var _pixelCheck = _subPixel * sign(yspd);
		while !place_meeting(x, y + _pixelCheck, global.collidibles_fall)
		{
			y += _pixelCheck;
		}
	
		//Set yspd to 0 to collide
		yspd = 0;
	}

	

	//fall
	if c_hsdur < 0
	{
		
		y += yspd;
	}
	
	if place_meeting(x, y, obj_spike)
	{
		die()
	}
if keyboard_check(ord("W"))
{
	c_hsdur = 0
}