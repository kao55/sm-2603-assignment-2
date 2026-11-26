class_name _muzzle
extends Node2D

@export var laser_scene: PackedScene
@export var player_id: int = 1 

var can_shoot: bool = true
var pressKey: String = ""

func _input(event: InputEvent) -> void:
	if pressKey.is_empty():
		return
		
	if Input.is_action_just_pressed(pressKey) and can_shoot:
		get_viewport().set_input_as_handled()
		
		var laser = laser_scene.instantiate()
		get_tree().current_scene.add_child(laser)

		laser.shooter = get_parent()
		laser.player_id = player_id

		var dir_code: int = Global.tank_direction_1 if player_id == 1 else Global.tank_direction_2
		laser.laser_direction = dir_code

		var offset := Vector2.ZERO
		match dir_code:
			1:
				offset = Vector2(0, -20)
				laser.rotation_degrees = 0
			2:
				offset = Vector2(20, 0)
				laser.rotation_degrees = 90
			3:
				offset = Vector2(0, 20)
				laser.rotation_degrees = 180
			4:
				offset = Vector2(-20, 0)
				laser.rotation_degrees = -90

		laser.global_position = get_parent().global_position + offset

		can_shoot = false
		$MuzzleTimer.start()
		await $MuzzleTimer.timeout
		can_shoot = true
