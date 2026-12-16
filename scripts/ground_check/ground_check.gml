function ground_check(_signal)
{
	var yep = false
	var hitPT = instance_place(x, y + _signal, obj_passUp) //hit pass thru
		if hitPT != noone
		{
			if (hitPT.dir == 0 and _signal = 1) or (hitPT.dir == 1 and _signal = -1)
			{
				yep = true
			}
		}
	if place_meeting(x, y + _signal, global.collidibles_fall) or yep 
	{
		return true	
	}
	else return false
}