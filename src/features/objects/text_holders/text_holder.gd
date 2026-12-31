extends Node2D

@export_category("text holder")
@export var texture_optional: Texture2D
@export var id: String

@export_category("Collision")
@export var collision_shape: Shape2D

@onready var collision: CollisionShape2D = $detect/CollisionShape2D


func _ready() -> void:
	if collision_shape:
		collision.shape = collision_shape
