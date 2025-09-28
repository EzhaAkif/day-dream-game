extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_accept"):
		var bullet = load("res://bullet.tscn").instantiate()
		bullet.position = $ship.global_position -Vector2(0,10)
		add_child(bullet)
		
	


func _on_enemy_spawn_timer_timeout() -> void:
	var enemy = load("res://enemy.tscn").instantiate()
	enemy.position = $enemySpawn.position
	add_child(enemy)
	
#func _on_enemy2_spawn_timer_timeout() -> void:
#	var enemy2 = load("res://enemy2.tscn").instantiate()
#	enemy2.position = $enemy2Spawn.position
#	add_child(enemy2)
	
