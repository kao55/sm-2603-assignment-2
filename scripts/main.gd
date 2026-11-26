extends Node2D


var is_game_over: bool = false

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	if is_game_over:
		return

	for player_id in Global.hp:
		if Global.hp[player_id] <= 0:
			gameover(player_id)
			break

func gameover(loser_id: int) -> void:
	is_game_over = true
