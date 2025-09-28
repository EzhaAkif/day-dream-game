extends CharacterBody2D

var direction

func _process(delta: float) -> void:
	direction = Input. get_vector("ui_left", "ui_right", "ui_up" , "ui_down")
	velocity = direction * 300
	move_and_slide()
