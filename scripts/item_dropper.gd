extends Node2D
@export var shield_item: PackedScene
@export var speed_item: PackedScene
@export var explosion_item: PackedScene
@export var pos: Vector2 = Vector2.ZERO
var item_type = 0
var drop_item

var map : Node2D
var map_pos: Vector2

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	pass

func _on_item_timer_timeout() -> void:
	item_type = int(randf_range(1, 4))
	if item_type == 1:
		drop_item = shield_item.instantiate()
		print("item1")
	elif item_type == 2:
		drop_item = speed_item.instantiate()
		print("item2")
	elif item_type == 3:
		drop_item = explosion_item.instantiate()
		print("item3")
	get_parent().add_child(drop_item)
	var map = get_node("../map1")
	var map_pos = map.global_position
	var random_x = int(randf_range(map_pos.x, map_pos.x+564))
	var random_y = int(randf_range(map_pos.y,map_pos.y+563))
	var pos = Vector2(random_x,random_y)
	$visibility_timer.start()
	drop_item.global_position = pos

func _on_visibility_timer_timeout() -> void:
	if drop_item != null:
		drop_item.test = false
