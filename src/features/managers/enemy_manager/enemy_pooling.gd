extends Node
class_name EnemyPooling

#{Declarations}-----------------------------------------------------------------
var selected : Array[CharacterDefinition] = []

#{draws}

func draw_enemies() -> Array[CharacterDefinition]:
	return selected
