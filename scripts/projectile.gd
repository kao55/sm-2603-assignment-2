class_name Projectile
extends Area2D

@export var speed: float = 500.0
var laser_direction: int = 1
var shooter: Node2D = null
var player_id: int
@export var max_range: float = 300.0
var traveled_distance: float = 0.0 
@export var fireEffect: PackedScene = preload("res://scenes/Components/fireEffect.tscn")
@export var iceEffect: PackedScene = preload("res://scenes/Components/iceEffect.tscn")


func _physics_process(delta: float) -> void:
	var step: float = speed * delta
	match laser_direction:
		1, 0:
			position.y -= step
		2:
			position.x += step
		3:
			position.y += step
		4:
			position.x -= step
			
	traveled_distance += step
	if traveled_distance >= max_range:
		spawn_laser_effect()
		queue_free() 


func _on_body_entered(body: Node2D) -> void:
	if body == shooter:
		return
		
	if body.has_method("hit"):
		match player_id:
			1:
				body.hit(1, player_id)
			2:
				body.hit(-1, player_id)
				
	call_deferred("spawn_laser_effect")
	queue_free()


func spawn_laser_effect() -> void:
	var effect_instance: Node2D = null
	match player_id:
		1:
			effect_instance = fireEffect.instantiate()
		2:
			effect_instance = iceEffect.instantiate()
			
	var tilemapNode: Node2D = get_tree().get_first_node_in_group("map")
	var tilemap: TileMapLayer  = tilemapNode.get_tree().get_first_node_in_group("TileMapLayer")
	
	if tilemap:
		var dir_vec := Vector2.ZERO
		match laser_direction:
			1, 0: dir_vec = Vector2.UP
			2: dir_vec = Vector2.RIGHT
			3: dir_vec = Vector2.DOWN
			4: dir_vec = Vector2.LEFT

		var hit_pos: Vector2 = global_position + dir_vec * 32.0
		var local_pos: Vector2 = tilemap.to_local(hit_pos)
		var cell_coords: Vector2i = tilemap.local_to_map(local_pos)

		
		effect_instance.position = tilemap.map_to_local(cell_coords)
		
		tilemap.add_child(effect_instance)
		
