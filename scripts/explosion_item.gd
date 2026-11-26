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
		if body is CharacterBody2D:
			queue_free()
			if body.player_id == 1:
				Global.explosion_1 += 1
			else:
				Global.explosion_2 += 1
	
func respawn() -> void:
	var random_x = int(randf_range(490,1400))
	var random_y = int(randf_range(100,1000))
	var pos = Vector2(random_x,random_y)
	global_position = pos
