extends Node
# CharacterManager

#{Declarations}-----------------------------------------------------------------

const path := "res://data/characters/character/resources/"
var char_def: Dictionary[String, CharacterDefinition]

#{_ready}-----------------------------------------------------------------------

func _ready() -> void:
	_scan_directory(path)
	print(char_def.keys())

#{_scan}------------------------------------------------------------------------

func _scan_directory(path: String) -> void:
	for entry in ResourceLoader.list_directory(path):
		var full_path := path.path_join(entry)

		if entry.ends_with("/"):
			_scan_directory(full_path)
			continue

		var definition: CharacterDefinition = load(full_path) as CharacterDefinition
		if definition == null:
			push_warning("No character definition : " + full_path)
		elif definition.id.is_empty():
			push_warning("empty Id : " + full_path)
		elif char_def.has(definition.id):
			push_warning("double Id  : " + definition.id)
		else:
			char_def[definition.id] = definition
