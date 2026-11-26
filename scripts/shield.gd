extends Area2D

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	global_position = get_parent().global_position
	rotation = get_parent().rotation

func _on_area_entered(area: Area2D) -> void:
	queue_free()
	area.queue_free()
