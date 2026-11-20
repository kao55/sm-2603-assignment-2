extends Node2D

@export var laser_scene : PackedScene
var can_shoot = true

func _input(event):
	if Input.is_action_just_pressed("shoot_1") && can_shoot:
		var laser = laser_scene.instantiate()
		if Global.tank_direction_1 == 1:
			laser.global_position = get_parent().global_position + Vector2(0, -60)
		elif Global.tank_direction_1 == 2:
			laser.global_position = get_parent().global_position + Vector2(60, 0)
		elif Global.tank_direction_1 == 3:
			laser.global_position = get_parent().global_position + Vector2(0, 60)
		elif Global.tank_direction_1 == 4:
			laser.global_position = get_parent().global_position + Vector2(-60, 0)	
		get_tree().root.get_node("Main").add_child(laser)
		can_shoot = false
		laser.tree_exited.connect(on_laser_destroyed)
		$MuzzleTimer.start()
		await $MuzzleTimer.timeout
		on_laser_destroyed()
		
func on_laser_destroyed():
	can_shoot = true
