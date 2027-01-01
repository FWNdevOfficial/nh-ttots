extends Node

#{Declarations}-----------------------------------------------------------------
var party : Array[CharacterInstance] = []


#{_ready}-----------------------------------------------------------------------

func _ready() -> void:
	party.append(CharacterInstance.new(CharacterManager.char_def["hero"]))
	print(party[0].definition.display_name)
	pass
