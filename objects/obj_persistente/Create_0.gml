cur_floor = 1

randomise()

global.collidibles_x = [
	obj_wall,
	obj_wallBreak,
	obj_box
]
global.collidibles_up = [
	obj_wall,
	obj_wallBreak,
	obj_passDown,
	obj_box
]
global.collidibles_fall = [
	obj_wall,
	obj_wallBreak,
	obj_passUp,
	obj_box
]

global.lost = false



frames = 60
tempo = 60

gameEnded = false