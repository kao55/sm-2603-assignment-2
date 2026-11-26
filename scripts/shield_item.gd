extends Area2D

var test = true

func _ready() -> void:
	visible = false

func _process(delta: float) -> void:
	if test == false:
		visible = true

func _on_body_entered(body: Node2D) -> void:
	if test:
		respawn()
	else:
		if body is _tank and not is_queued_for_deletion():
			queue_free()
			Global.collect_item(body.player_id, 0)
	
func respawn() -> void:
	var random_x = int(randf_range(490,1400))
	var random_y = int(randf_range(100,1000))
	var pos = Vector2(random_x,random_y)
	global_position = pos
