extends Node2D

func _ready() -> void:
	$Timer.timeout.connect(queue_free)

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is _tank and body.player_id == 2:
		$Area2D/StaticBody2D.add_collision_exception_with(body)

func _on_area_2d_body_exited(body: Node2D) -> void:
	if body is _tank and body.player_id == 2:
		$Area2D/StaticBody2D.remove_collision_exception_with(body)
