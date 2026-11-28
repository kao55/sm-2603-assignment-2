extends AnimatedSprite2D

const SHEETS := [
	preload("res://assets/fire_slime_death_sheet_48px.png"),
	preload("res://assets/frost_slime_death_sheet_48px.png"),
]


func setup(player_id: int, tint: Color, flash_color: Color, flash_duration: float) -> void:
	name = "SlimeDeath"
	process_mode = Node.PROCESS_MODE_ALWAYS
	texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	sprite_frames = SpriteFrames.new()
	sprite_frames.set_animation_loop("default", false)
	sprite_frames.set_animation_speed("default", 15.0)
	for index in range(6):
		var texture := AtlasTexture.new()
		texture.atlas = SHEETS[player_id - 1]
		texture.region = Rect2(index * 48, 0, 48, 48)
		texture.filter_clip = true
		sprite_frames.add_frame("default", texture)
	self_modulate = flash_color
	var flash := create_tween()
	flash.tween_interval(flash_duration)
	flash.tween_callback(func() -> void: self_modulate = tint)
	play()
