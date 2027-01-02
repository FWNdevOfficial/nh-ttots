extends Node
class_name BattleManager

#{Declartions}------------------------------------------------------------------
var enemy_pooling := EnemyPooling.new()
var party : Array[CharacterInstance] = []
var enemies : Array[CharacterInstance] = []
var order : Array[CharacterInstance] = []
var turn : int = 0
var loop : int = 0

#{preparation}------------------------------------------------------------------

func append_battle(pool : PoolResource, battle_scene : BattleScene) -> void:
	Menu.can_open_menu = false
	order.clear()
	turn = 0
	party = PartyManager.party.duplicate()
	enemies = enemy_pooling.draw_enemies(pool)
	set_turn_order()
	loop = order.size()
	battle_scene.setup_visual(party, enemies)
	battle()
	
func set_turn_order() -> void:
	order.clear()
	for character in party + enemies:
		if character.current_vitality > 0:
			order.append(character)
	order.shuffle() # départage les égalités au hasard
	order.sort_custom(func(a: CharacterInstance, b: CharacterInstance) -> bool:
		return a.definition.speed > b.definition.speed
	)

#{battle}-----------------------------------------------------------------------

func battle() -> bool:
	return true
