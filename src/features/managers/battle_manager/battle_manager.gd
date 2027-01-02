extends Node
class_name BattleManager

#{Declartions}------------------------------------------------------------------
var enemy_pooling := EnemyPooling.new()
var party : Array[CharacterInstance] = []
var enemies : Array[CharacterInstance] = []
var order : Array[CharacterInstance] = []
var turn : int = 0

#{preparation}------------------------------------------------------------------

func append_battle(pool : PoolResource) -> void:
	turn = 0
	party = PartyManager.party
	enemies = enemy_pooling.draw_enemies(pool)
	set_turn_oder()
	battle()
	
func set_turn_oder() -> void:
	pass

#{battle}-----------------------------------------------------------------------

func battle() -> bool:
	return true
