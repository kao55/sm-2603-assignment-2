extends AnimatedSprite2D

const GHOST_SPACING := 23.0
const GHOST_DURATION := 0.2

@onready var tank := get_parent() as CharacterBody2D
@onready var tank_sprite := tank.get_node("Sprite2D") as Sprite2D
@onready var last_ghost_position := tank.global_position

var age := 0.0
var strength := 0.0


func _physics_process(delta: float) -> void:
	age += delta
	var movement := tank.get_real_velocity()
	var moving := movement.length_squared() > 1.0
	strength = move_toward(strength, 1.0 if moving else 0.0, delta / 0.15)
	var expansion := lerpf(0.5, 1.0, clampf(age / 0.15, 0.0, 1.0))
	scale = Vector2.ONE * lerpf(1.55, 2.2, strength) * expansion
	self_modulate.a = lerpf(0.55, 1.0, strength)

	if not moving:
		last_ghost_position = tank.global_position
		return

	global_rotation = Vector2.UP.angle_to(movement)
	if tank.global_position.distance_to(last_ghost_position) >= GHOST_SPACING:
		last_ghost_position = tank.global_position
		_spawn_ghost()


func _spawn_ghost() -> void:
	var ghost := Sprite2D.new()
	ghost.top_level = true
	ghost.texture = tank_sprite.texture
	ghost.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	ghost.z_as_relative = false
	ghost.z_index = tank.z_index - 1
	ghost.self_modulate = Color(0.55, 1.0, 0.75, 0.28)
	add_child(ghost)
	ghost.global_transform = tank_sprite.global_transform
	var fade := ghost.create_tween()
	fade.tween_property(ghost, "self_modulate:a", 0.0, GHOST_DURATION)
	fade.tween_callback(ghost.queue_free)


func expire() -> void:
	set_physics_process(false)
	var fade := create_tween()
	fade.tween_property(self, "self_modulate:a", 0.0, 0.15)
	fade.tween_interval(GHOST_DURATION - 0.15)
	fade.tween_callback(queue_free)
