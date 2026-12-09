extends CharacterBody2D

const _speed: float = 240.0


func _physics_process(_delta: float) -> void:
	var direction := Input.get_vector(&"move_left", &"move_right", &"move_up", &"move_down")
	velocity = direction * _speed
	move_and_slide()
