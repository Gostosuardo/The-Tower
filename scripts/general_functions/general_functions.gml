function controlsSetup()
{
	bufferTime = 20;
	
	dashDir = 0;
	
	dashKeyBuffered = false;
	dashKeyBufferTimer = 0;
	jumpKeyBuffered = 0;
	jumpKeyBufferTimer = 0;
}



function getControls(){
	//Direction inputs
	rightKey = keyboard_check_pressed(ord("D")) + keyboard_check_pressed(vk_right) + gamepad_button_check_pressed(0, gp_padr);
		rightKey = clamp(rightKey, 0, 1);
	leftKey = keyboard_check_pressed(ord("A")) + keyboard_check_pressed(vk_left) + gamepad_button_check_pressed(0, gp_padl);
		leftKey = clamp(leftKey, 0, 1);
	
	//Action inputs
	jumpKeyPressed = keyboard_check_pressed(vk_space) + gamepad_button_check_pressed(0, gp_face1);
		clamp(jumpKeyPressed, 0, 1)
		
	jumpKey = keyboard_check(vk_space) + gamepad_button_check(0, gp_face1);
		clamp(jumpKey, 0, 1)
	
	//Dash key buffering
	var pressedDir = rightKey - leftKey
	if pressedDir != 0
	{
		dashDir = pressedDir
		dashKeyBufferTimer = bufferTime;
	}
	if dashKeyBufferTimer > 0
	{
		dashKeyBuffered = true;
		dashKeyBufferTimer --;
	} 
	else 
	{
		dashKeyBuffered = false;
	}
	
	//Jump key buffering
	if jumpKeyPressed
	{
		jumpKeyBufferTimer = bufferTime;
	}
	if jumpKeyBufferTimer > 0
	{
		jumpKeyBuffered = 1;
		jumpKeyBufferTimer --;
	} 
	else 
	{
		jumpKeyBuffered = 0;
	}
}