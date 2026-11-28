extends Node

const SLIME_DEATH := preload("res://scripts/slime_death.gd")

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
var winner_id: int = 0


func _process(delta: float) -> void:
	if is_game_over:
		return

	for player_id in hp:
		if hp[player_id] <= 0:
			gameover(player_id)
			break

func gameover(loser_id: int) -> void:
	if is_game_over:
		return
	is_game_over = true
	winner_id = 2 if loser_id == 1 else 1
	get_tree().paused = true
	var loser := tanks.get(loser_id) as Node2D
	if is_instance_valid(loser):
		_play_death.call_deferred(loser_id, loser.sprite.global_transform,
			loser.original_color, loser.HIT_FLASH_COLOR, loser.HIT_FLASH_DURATION)
	else:
		_open_game_over.call_deferred()


func _play_death(player_id: int, pose: Transform2D, tint: Color,
		flash_color: Color, flash_duration: float) -> void:
	var effect := SLIME_DEATH.new()
	get_tree().current_scene.add_child(effect)
	effect.global_transform = pose
	effect.z_index = 10
	effect.setup(player_id, tint, flash_color, flash_duration)
	await effect.animation_finished
	effect.queue_free()
	_open_game_over()


func _open_game_over() -> void:
	var error := get_tree().change_scene_to_file("res://scenes/game_over.tscn")
	if error != OK:
		get_tree().paused = false
		push_error("Unable to open game over: %s" % error_string(error))

func reset_game() -> void:
	is_game_over = false
	winner_id = 0
	tanks.clear()
	tank_directions.clear()
	hp = { 1: 3, 2: 3 }
	item_slots = {1: [-1, -1, -1], 2: [-1, -1, -1]}
	for player_id in item_slots:
		for item in ITEM_NAMES:
			set("%s_%d" % [item, player_id], 0)

const ITEM_NAMES := ["shield", "speed", "explosion"]
var item_slots := {1: [-1, -1, -1], 2: [-1, -1, -1]}


func get_item_count(player_id: int, kind: int) -> int:
	return int(get("%s_%d" % [ITEM_NAMES[kind], player_id]))


func is_item_active(player_id: int, kind: int) -> bool:
	var tank := tanks.get(player_id) as Node
	if not is_instance_valid(tank):
		return false
	var item_use := tank.get_node_or_null("item_use%d" % player_id)
	return item_use != null and bool(item_use.get("using_item%d" % (kind + 1)))


func get_item_slots(player_id: int) -> Array:
	var slots: Array = item_slots[player_id]
	var next_slot := 0
	for kind: int in slots:
		if kind >= 0 and (get_item_count(player_id, kind) > 0 or is_item_active(player_id, kind)):
			slots[next_slot] = kind
			next_slot += 1
	for index in range(next_slot, slots.size()):
		slots[index] = -1
	return slots


func collect_item(player_id: int, kind: int) -> void:
	var slots := get_item_slots(player_id)
	if not slots.has(kind):
		var empty := slots.find(-1)
		if empty == -1:
			return
		slots[empty] = kind
	set("%s_%d" % [ITEM_NAMES[kind], player_id], get_item_count(player_id, kind) + 1)


func get_pressed_item(event: InputEvent, player_id: int) -> int:
	var slots := get_item_slots(player_id)
	for index in range(slots.size()):
		var kind: int = slots[index]
		if kind >= 0 and event.is_action_pressed("item%d_%d" % [index + 1, player_id]):
			if get_item_count(player_id, kind) > 0 and not is_item_active(player_id, kind):
				return kind
	return -1
