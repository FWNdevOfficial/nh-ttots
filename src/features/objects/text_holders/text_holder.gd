@tool
extends Node2D
#{Exports}----------------------------------------------------------------------
@export_category("Text holder")
@export var texture_optional: Texture2D
@export var id: String
@onready var detect: Area2D = $detect

@export_category("Collision")
@export var collision_shape: Shape2D:
	set(value):
		collision_shape = value
		_update_collision()

#{Declartions}------------------------------------------------------------------
var player_can_interact : bool = false

#{_ready}-----------------------------------------------------------------------
func _ready() -> void:
	_update_collision()
	detect.body_entered.connect(_on_body_entered)
	detect.body_exited.connect(_on_body_exited)

#{_update_collision}------------------------------------------------------------
func _update_collision() -> void:
	var collision := get_node_or_null("detect/CollisionShape2D") as CollisionShape2D

	if collision:
		collision.shape = collision_shape
#{Input}------------------------------------------------------------------------
func _input(event: InputEvent) -> void:
	if player_can_interact and event.is_action_pressed("interact"):
		# Évite que le même appui fasse aussi tourner la page.
		get_viewport().set_input_as_handled()
		TextBox.show_text(id)

#{detections}-------------------------------------------------------------------
func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		print("Le joueur est entré dans :", id)
		player_can_interact = true


func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		print("Le joueur est sorti de :", id)
		player_can_interact = false
