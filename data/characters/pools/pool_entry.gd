extends Resource
class_name PoolEntry

@export_category("parameters")
@export var enemy : CharacterDefinition
@export_range(0,1,0.01) var weight : float = 0.5
@export_range(1,99) var min_level: int = 1
@export_range(1,99) var max_level: int = 1
