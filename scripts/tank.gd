extends Area2D
@export var speed = 200

var screen_size
var x_direction = Vector2.ZERO
var y_direction = Vector2.ZERO

func _ready() -> void:
	screen_size = get_viewport_rect().size

func _process(delta: float) -> void:
	var inputX = Input.get_axis("left_1", "right_1")
	var inputY = Input.get_axis("up_1", "down_1")
	if inputY == 0:
		if inputX > 0:
			x_direction = Vector2.RIGHT
			rotation_degrees = 90
			Global.tank_direction_1 = 2
		elif inputX < 0:
			x_direction = Vector2.LEFT
			rotation_degrees = 270
			Global.tank_direction_1 = 4
		else:
			x_direction = Vector2.ZERO
		position.x += delta * speed * x_direction.x
		position = position.clamp(Vector2.ZERO, screen_size)
	if inputX == 0:
		if inputY > 0:
			y_direction = Vector2.DOWN
			rotation_degrees = 180
			Global.tank_direction_1 = 3
		elif inputY < 0:
			y_direction = Vector2.UP
			rotation_degrees = 0
			Global.tank_direction_1 = 1
		else:
			y_direction = Vector2.ZERO
		position.y += delta * speed * y_direction.y
		position = position.clamp(Vector2.ZERO, screen_size)

func _on_area_entered(area: Area2D) -> void:
	if area.get_collision_layer_value(2):
		Global.hp_1 -= 1
		area.queue_free()
