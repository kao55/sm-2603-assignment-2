extends Area2D

@onready var bubble: AnimatedSprite2D = $AnimatedSprite2D

var ending := false


func _ready() -> void:
	bubble.global_rotation = 0.0
	bubble.animation_finished.connect(_on_animation_finished)
	bubble.play(&"appear")


func _process(_delta: float) -> void:
	bubble.global_rotation = 0.0


func expire() -> void:
	if ending:
		return
	_begin_ending()
	bubble.pause()
	var fade := create_tween().set_parallel()
	fade.tween_property(bubble, "scale", bubble.scale * 0.55, 0.2)
	fade.tween_property(bubble, "modulate:a", 0.0, 0.2)
	fade.finished.connect(queue_free)


func _on_area_entered(area: Area2D) -> void:
	if ending or area.is_queued_for_deletion():
		return
	_begin_ending()
	area.queue_free()
	bubble.play(&"burst")


func _begin_ending() -> void:
	ending = true
	set_deferred("monitoring", false)
	set_deferred("collision_layer", 0)


func _on_animation_finished() -> void:
	match bubble.animation:
		&"appear":
			bubble.play(&"idle")
		&"burst":
			queue_free()
