if place_meeting(x, y, obj_player)
{
	camera_set_view_pos(view_camera[0], camera_get_view_x(view_camera[0]), camera_get_view_y(view_camera[0]) - 544);
	instance_destroy()
}