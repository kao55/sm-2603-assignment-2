extends Node2D

func _ready() -> void:
	$Timer.timeout.connect(queue_free)

func _on_area_2d_body_entered(body: Node2D) -> void:

	if body is _tank and body.player_id == 2:
		body.hp -= 1
		body._flash_on_hit()
		queue_free() 

func _on_area_2d_area_entered(area: _brick) -> void:
	if area is _brick and area.hp >= 0:
		queue_free()
