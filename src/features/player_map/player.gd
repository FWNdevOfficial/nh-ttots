extends CharacterBody2D
#{Declartions}------------------------------------------------------------------
@export var speed: float = 300.0

#{_physics_process}-------------------------------------------------------------
func _physics_process(_delta: float) -> void:
	# get_vector limite la longueur à 1 : même vitesse en diagonale.
	var direction := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = direction * speed
	move_and_slide()
