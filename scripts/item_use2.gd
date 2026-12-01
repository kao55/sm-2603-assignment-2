extends Node2D

const EXPLOSION_EFFECT = preload("res://scenes/Components/explosion_effect.tscn")
const SPEED_EFFECT = preload("res://scenes/Components/speed_effect.tscn")

var speed_effect: AnimatedSprite2D

@export var shield_scene: PackedScene
@export var laser_scene: PackedScene

var using_item1 = false
var using_item2 = false
var using_item3 = false
var offset1 := Vector2.ZERO
var offset2 := Vector2.ZERO
var offset3 := Vector2.ZERO
var offset4 := Vector2.ZERO


func _ready() -> void:
	pass

func _input(event: InputEvent) -> void:
	var kind := Global.get_pressed_item(event, 2)
	if kind == 0:
		Global.shield_2 -= 1
		using_item1 = true
		var shield = shield_scene.instantiate()
		get_parent().add_child(shield)
		$shield_timer2.start()
	elif kind == 1:
		Global.speed_2 -= 1
		using_item2 = true
		get_parent().speed += 100
		speed_effect = SPEED_EFFECT.instantiate()
		get_parent().add_child(speed_effect)
		$speed_timer2.start()
	elif kind == 2:
		Global.explosion_2 -= 1
		using_item3 = true
		explosion()

func _on_tank_2_child_exiting_tree(node: Node) -> void:
	if node.name == "shield":
		$shield_timer2.stop()
		using_item1 = false

func _on_speed_timer_2_timeout() -> void:
	$speed_timer2.stop()
	using_item2 = false
	get_parent().speed -= 100
	if is_instance_valid(speed_effect):
		speed_effect.expire()
		speed_effect = null

func _on_shield_timer_2_timeout() -> void:
	var shield = get_parent().get_node_or_null("shield")
	if is_instance_valid(shield):
		shield.expire()
	
func explosion():
	var player := get_parent() as Node2D
	var effect := EXPLOSION_EFFECT.instantiate() as AnimatedSprite2D
	player.get_parent().add_child(effect)
	effect.global_position = player.global_position

	var laser1 = laser_scene.instantiate()
	var laser2 = laser_scene.instantiate()
	var laser3 = laser_scene.instantiate()
	var laser4 = laser_scene.instantiate()
	
	laser1.shooter = get_parent()
	laser2.shooter = get_parent()
	laser3.shooter = get_parent()
	laser4.shooter = get_parent()
	
	offset1 = Vector2(0, -20)
	laser1.rotation_degrees = 0
	laser1.laser_direction = 1
	laser1.tree_exiting.connect(_on_explosion_projectile_exiting, CONNECT_ONE_SHOT)
	get_parent().add_child(laser1)
	laser1.global_position = get_parent().global_position + offset1
	
	offset2 = Vector2(20, 0)
	laser2.rotation_degrees = 90
	laser2.laser_direction = 2
	get_parent().add_child(laser2)
	laser2.global_position = get_parent().global_position + offset2
	
	offset3 = Vector2(0, 20)
	laser3.rotation_degrees = 180
	laser3.laser_direction = 3
	get_parent().add_child(laser3)
	laser3.global_position = get_parent().global_position + offset3
	
	offset4 = Vector2(-20, 0)
	laser4.rotation_degrees = -90
	laser4.laser_direction = 4
	get_parent().add_child(laser4)
	laser4.global_position = get_parent().global_position + offset4


func _on_explosion_projectile_exiting() -> void:
	using_item3 = false
