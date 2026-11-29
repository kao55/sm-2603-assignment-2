extends Area2D

@onready var itemCatchSfx: AudioStream = preload("res://assets/audio/heal.mp3")

func _on_area_entered(area: Area2D) -> void:
	print("Catch!")
	Audio.sfxPlay(itemCatchSfx)
	area.queue_free()
