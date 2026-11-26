class_name _brick
extends StaticBody2D 

@export var hp: int = 1
@export var score_value: int = 100

func hit(damage: int = 1, attacker_id: int = 0) -> void:
	hp -= damage
	if hp <= 0:
		queue_free()
