extends Node2D

@onready var bgm: AudioStream = preload("res://assets/audio/Smiley - July (O-Cho 8bit remix).mp3")

func _enter_tree() -> void:
	Global.reset_game()
	
func _ready() -> void:
	Audio.bgmPlay(bgm)
