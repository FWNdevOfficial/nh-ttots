extends Node2D
class_name BattleScene

#{Declarations}-----------------------------------------------------------------
const CHARACTER_SCENE := preload("res://src/features/entities/battle/battle_character.tscn")
const TEST_POOL_PATH := "res://data/characters/pools/data/pools/test_pool_1.tres"

var _visuals : Array[BattleCharacter] = []

#{_ready}-----------------------------------------------------------------------
func _ready() -> void:
	# Test : uniquement quand la scène est lancée seule (F6).
	if get_tree().current_scene == self:
		var manager := BattleManager.new()
		add_child(manager)
		manager.append_battle(load(TEST_POOL_PATH), self)

#{visuals}----------------------------------------------------------------------

func setup_visual(party: Array[CharacterInstance], enemies: Array[CharacterInstance]) -> void:
	for visual in _visuals:
		visual.queue_free()
	_visuals.clear()
	_place_team(party, $party_pos)
	_place_team(enemies, $enemy_pos)
	


# Le personnage n°i va sur le marker n°i.
func _place_team(characters: Array[CharacterInstance], positions: Node2D) -> void:
	if characters.size() > positions.get_child_count():
		push_warning("Pas assez de positions : " + positions.name)

	for i in mini(characters.size(), positions.get_child_count()):
		var marker := positions.get_child(i) as Marker2D
		var visual := CHARACTER_SCENE.instantiate() as BattleCharacter
		visual.scale = Vector2(2.0, 2.0)
		add_child(visual)
		# Position seule : l'échelle du marker ne doit pas s'appliquer.
		visual.global_position = marker.global_position
		visual.setup(characters[i])
		_visuals.append(visual)
