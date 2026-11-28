extends Node2D

var score: int = 1
var current_tank: Tank = null 

@onready var bombsite: Area2D = $TileMapLayer/Bombsite
@onready var timer: Timer = $TileMapLayer/Bombsite/ScoreTimer


func _ready() -> void:
	timer.wait_time = 5.0
	timer.one_shot = false 
	

	bombsite.body_entered.connect(_on_body_entered)
	bombsite.body_exited.connect(_on_body_exited)
	timer.timeout.connect(_on_score_timer_timeout)


func _on_body_entered(body: Node2D) -> void:
	if body is Tank:
		current_tank = body
		timer.start()


func _on_body_exited(body: Node2D) -> void:
	if body == current_tank:
		current_tank = null
		timer.stop() 


func _on_score_timer_timeout() -> void:
	if current_tank != null and current_tank.has_method("updateScore"):
		current_tank.updateScore(current_tank.player_id, score)
