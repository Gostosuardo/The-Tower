if place_meeting(x, y, obj_player) and on = false
{
	visible = false
	on = true
}
if on = false
{
	desiredCamY = camera_get_view_y(view_camera[0]) - 544
}

//camera_set_view_pos(view_camera[0], camera_get_view_x(view_camera[0]), camera_get_view_y(view_camera[0]) - 544);

if on = true and camera_get_view_y(view_camera[0]) != desiredCamY
{
	moveSpeed *= moveMult
	camera_set_view_pos(view_camera[0], camera_get_view_x(view_camera[0]), camera_get_view_y(view_camera[0]) - moveSpeed);
}

if camera_get_view_y(view_camera[0]) < desiredCamY 
{
	camera_set_view_pos(view_camera[0], camera_get_view_x(view_camera[0]), desiredCamY );
	instance_destroy(id)
}