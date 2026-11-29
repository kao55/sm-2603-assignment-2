class_name _tank
extends CharacterBody2D

const HIT_FLASH_COLOR := Color("#FF245E")
const HIT_FLASH_DURATION := 0.22

@export var speed: float = 200.0
@export var player_id: int = 1 
@export var hp: int = 3

@onready var sprite: Sprite2D = $Sprite2D
@onready var original_color: Color = sprite.self_modulate
@onready var hitSfx: AudioStream = preload("res://assets/audio/hit.mp3")

var hit_flash: Tween


func _ready() -> void:
	Global.tanks[player_id] = self
	Global.hp[player_id] = hp

func hit(damage: int = 1, attacker_id: int = 0) -> void:
	if Global.is_game_over:
		return
	var previous_hp := hp
	hp = max(hp - damage, 0)
	Global.hp[player_id] = hp
	if hp < previous_hp:
		Audio.sfxPlay(hitSfx)
		_flash_on_hit()
	if hp <= 0:
		Global.gameover(player_id)
		Global.tanks.erase(player_id)
		queue_free()


func _flash_on_hit() -> void:
	if hit_flash:
		hit_flash.kill()
	sprite.self_modulate = HIT_FLASH_COLOR
	hit_flash = create_tween()
	hit_flash.tween_interval(HIT_FLASH_DURATION)
	hit_flash.tween_callback(func() -> void: sprite.self_modulate = original_color)


func _physics_process(delta: float) -> void:
	var suffix := "_1" if player_id == 1 else "_2"
	var input_x := Input.get_axis("left" + suffix, "right" + suffix)
	var input_y := Input.get_axis("up" + suffix, "down" + suffix)

	var dir := Vector2.ZERO

	if input_y == 0 and input_x != 0:
		if input_x > 0:
			dir = Vector2.RIGHT
			rotation_degrees = 90
			_set_global_direction(2)
		elif input_x < 0:
			dir = Vector2.LEFT
			rotation_degrees = 270
			_set_global_direction(4)
	elif input_x == 0 and input_y != 0:
		if input_y > 0:
			dir = Vector2.DOWN
			rotation_degrees = 180
			_set_global_direction(3)
		elif input_y < 0:
			dir = Vector2.UP
			rotation_degrees = 0
			_set_global_direction(1)

	velocity = dir * speed
	move_and_slide()

	var screen_size := get_viewport_rect().size
	global_position = global_position.clamp(Vector2.ZERO, screen_size)

func _set_global_direction(dir_code: int) -> void:
	Global.tank_directions[player_id] = dir_code
