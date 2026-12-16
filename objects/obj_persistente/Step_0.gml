if keyboard_check(vk_escape) {game_end()}

if keyboard_check(vk_tab) {window_set_fullscreen(true)}

if keyboard_check(vk_shift) {game_restart()}

if keyboard_check_pressed(vk_f1) 
{
	camera_set_view_pos(view_camera[0], camera_get_view_x(view_camera[0]), camera_get_view_y(view_camera[0]) - 544);
	//obj_player.x = 464
	obj_player.y -= 544
	
}
if keyboard_check(vk_enter) {room_goto(Room2)}

//if gameEnded = false
//{
//	frames--;

//	if (frames <= 0)
//	{
//	    frames = 60;
//	    tempo--;
//	}
//	if tempo < 0
//	{
//		die()
//	}
//}




	
if camera_get_view_y(view_camera[0]) <= 64
{
	gameEnded = true 
	
	
}