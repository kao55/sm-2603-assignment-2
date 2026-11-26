extends Panel
@onready var icon: TextureRect = $Icon
var shield = ("res://assets/shield up.png")

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	#if Global.shield_1 > 0 and icon == null:
		#icon = shield
		pass
