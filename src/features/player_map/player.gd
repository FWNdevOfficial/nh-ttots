extends CharacterBody2D


const SPEED = 300.0


func _physics_process(_delta: float) -> void:
	# get_vector limite la longueur à 1 : même vitesse dans les 8 directions.
	var direction := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = direction * SPEED

	move_and_slide()
