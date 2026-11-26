extends Node

#var hp_1 = 3
#var hp_2 = 3
#var tank_direction_1 = 0
#var tank_direction_2 = 0
var shield_1 = 0
var shield_2 = 0
var speed_1 = 0
var speed_2 = 0
var explosion_1 = 0
var explosion_2 = 0

func _ready() -> void:
	pass


var tanks: Dictionary = {}
var tank_directions: Dictionary = {}
var hp: Dictionary = {
	1: 3,
	2: 3
}

var is_game_over: bool = false


func _process(delta: float) -> void:
	if is_game_over:
		return

	for player_id in hp:
		if hp[player_id] <= 0:
			gameover(player_id)
			break

func gameover(loser_id: int) -> void:
	is_game_over = true

func reset_game() -> void:
	is_game_over = false
	tanks.clear()
	tank_directions.clear()
	hp = { 1: 3, 2: 3 }
