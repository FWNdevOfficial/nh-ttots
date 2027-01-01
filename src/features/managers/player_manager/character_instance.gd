extends RefCounted
class_name CharacterInstance

#{Declarations}-----------------------------------------------------------------
var definition: CharacterDefinition
var level: int = 1
var experience: int = 0
var current_vitality: int
var xp_to_next : int = 120

signal character_dead
signal vitality_changed

#{_init}------------------------------------------------------------------------
func _init(character_definition: CharacterDefinition) -> void:
	definition = character_definition
	current_vitality = definition.max_vitality


#{life manager]-----------------------------------------------------------------

func edit_current_vitality (amount: int) -> void:
	current_vitality = clampi(current_vitality - amount, 0, definition.max_vitality)
	if current_vitality <= 0:
		
		character_dead.emit()
	vitality_changed.emit()
	
	
	
