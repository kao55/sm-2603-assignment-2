extends Area2D

@export var speed = 400
var laser_direction = 0

func _ready() -> void:
	laser_direction = Global.tank_direction_1

func _process(delta: float) -> void:
	if laser_direction == 1 || laser_direction == 0:
		position.y -= delta * speed
	elif laser_direction == 2:
		position.x += delta * speed
	elif laser_direction == 3:
		position.y += delta * speed
	elif laser_direction == 4:
		position.x -= delta * speed	
