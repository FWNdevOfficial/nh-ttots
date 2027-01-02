extends Resource
class_name PoolResource

@export_category("Enemy Pool")
@export var id : String
@export var enemies : Array[PoolEntry]
@export_category("Number Pool")
@export_range(0 ,1, 0.01) var one_enemy: float = 0.20
@export_range(0 ,1, 0.01) var two_enemy: float = 0.20
@export_range(0 ,1, 0.01) var three_enemy: float = 0.20
@export_range(0 ,1, 0.01) var four_enemy: float = 0.20
@export_range(0 ,1, 0.01) var five_enemy: float = 0.20
