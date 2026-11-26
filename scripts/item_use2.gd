extends Node2D

@export var shield_scene: PackedScene
@export var laser_scene: PackedScene

var have_item1 = false
var have_item2 = false
var have_item3 = false
var using_item1 = false
var using_item2 = false
var using_item3 = false
var offset1 := Vector2.ZERO
var offset2 := Vector2.ZERO
var offset3 := Vector2.ZERO
var offset4 := Vector2.ZERO


func _ready() -> void:
	pass

func _process(delta: float) -> void:
	if Global.shield_2 > 0:
		have_item1 = true
	if Global.speed_2 > 0:
		have_item2 = true
	if Global.explosion_2 > 0:
		have_item3 = true

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("item1_2") and have_item1 and using_item1 == false:
		Global.shield_2 -= 1
		using_item1 = true
		if Global.shield_2 == 0:
			have_item1 = false
		var shield = shield_scene.instantiate()
		get_parent().add_child(shield)
		shield.global_position = get_parent().global_position
		shield.rotation = get_parent().rotation
		$shield_timer2.start()
	elif Input.is_action_just_pressed("item2_2") and have_item2 and using_item2 == false:
		Global.speed_2 -= 1
		using_item2 = true
		if Global.speed_2 == 0:
			have_item2 = false
		get_parent().speed += 100
		$speed_timer2.start()
	elif Input.is_action_just_pressed("item3_2") and have_item3 and using_item3 == false:
		Global.explosion_2 -= 1
		using_item3 = true
		if Global.explosion_2 == 0:
			have_item3 = false
		explosion()

func _on_tank_2_child_exiting_tree(node: Node) -> void:
	if node.name == "shield":
		using_item1 = false
	elif node.name == "Laser":
		using_item3 = false

func _on_speed_timer_2_timeout() -> void:
	$speed_timer2.stop()
	using_item2 = false
	get_parent().speed -= 100

func _on_shield_timer_2_timeout() -> void:
	get_parent().remove_child(get_parent().get_node("shield"))
	
func explosion():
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
