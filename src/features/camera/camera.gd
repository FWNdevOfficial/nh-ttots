extends Camera2D

#{Declartions}------------------------------------------------------------------
@export var follow_sharpness: float = 10.0

var _player: Node2D
var _following: bool = true
var _tween: Tween

#{_ready}-----------------------------------------------------------------------
func _ready() -> void:
	process_physics_priority = 1

#{_physics}---------------------------------------------------------------------
func _physics_process(delta: float) -> void:
	var previous := _player
	if not _find_player() or not _following:
		return

	# Nouveau joueur (nouvelle scène) : placement direct, sans glissement.
	if _player != previous:
		snap_to_player()
		return

	var weight := 1.0 - exp(-follow_sharpness * delta)
	global_position = global_position.lerp(_player.global_position, weight)


#{slide_to}---------------------------------------------------------------------
func slide_to(target: Vector2, duration: float = 1.0) -> void:
	_following = false
	_new_tween().tween_property(self, "global_position", target, duration)


#{return to player}-------------------------------------------------------------
func return_to_player(duration: float = 1.0) -> void:
	if not _find_player():
		_stop_tween()
		_following = true
		return

	_following = false
	var start := global_position
	
	var step := func(weight: float) -> void:
		if _find_player():
			global_position = start.lerp(_player.global_position, weight)

	var tween := _new_tween()
	tween.tween_method(step, 0.0, 1.0, duration)
	tween.tween_callback(func() -> void: _following = true)


#{snap to player}---------------------------------------------------------------
func snap_to_player() -> void:
	_stop_tween()
	_following = true
	if _find_player():
		global_position = _player.global_position
		reset_smoothing()


func _find_player() -> bool:
	if not is_instance_valid(_player) or not _player.is_inside_tree():
		_player = get_tree().get_first_node_in_group("player") as Node2D
	return _player != null


func _new_tween() -> Tween:
	_stop_tween()
	_tween = create_tween()
	_tween.set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	_tween.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	return _tween


func _stop_tween() -> void:
	if _tween:
		_tween.kill()
