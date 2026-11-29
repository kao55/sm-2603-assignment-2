class_name _muzzle
extends Node2D

@export var laser_scene: PackedScene
@export var player_id: int = 1 
@onready var shootSfx: AudioStream = preload("res://assets/audio/shoot1.mp3")

var can_shoot: bool = true
var pressKey: String = ""

func _ready() -> void:
	pass # 預留給子類別呼叫 super._ready()

func _input(event: InputEvent) -> void:
	if pressKey.is_empty():
		return
		
	if event.is_action_pressed(pressKey, false) and can_shoot:
		if laser_scene == null:
			return

		var laser = laser_scene.instantiate()
		get_tree().current_scene.add_child(laser)

		laser.shooter = get_parent()
		laser.player_id = player_id

		var dir_code: int = Global.tank_directions.get(player_id, 1)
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

		Audio.sfxPlay(shootSfx)
		
		can_shoot = false
		$MuzzleTimer.start()
		await $MuzzleTimer.timeout
		if is_inside_tree():
			can_shoot = true
