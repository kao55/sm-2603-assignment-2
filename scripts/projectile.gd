class_name _projectile
extends Area2D

@export var speed: float = 500.0
var laser_direction: int = 1
var shooter: Node2D = null
var player_id: int = 1 

func _physics_process(delta: float) -> void:
	match laser_direction:
		1, 0:
			position.y -= speed * delta
		2:
			position.x += speed * delta
		3:
			position.y += speed * delta
		4: 
			position.x -= speed * delta

func _on_body_entered(body: Node2D) -> void:
	if body == shooter:
		return
		
	if body.has_method("hit"):
		body.hit(1, player_id)
		
	queue_free()
