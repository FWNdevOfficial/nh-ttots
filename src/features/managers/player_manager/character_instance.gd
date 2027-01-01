extends RefCounted
class_name CharacterInstance

#{Declarations}-----------------------------------------------------------------
var definition: CharacterDefinition
var level: int = 1
var experience: int = 0
var current_vitality: int
var xp_to_next : int = 120


#{_init}------------------------------------------------------------------------
func _init(character_definition: CharacterDefinition) -> void:
	definition = character_definition
	current_vitality = definition.max_vitality
