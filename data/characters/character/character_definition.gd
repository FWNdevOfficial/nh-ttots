extends Resource
class_name CharacterDefinition

@export_category("Character")
@export var id : String
@export var display_name : String
@export var battle_visual : SpriteFrames
@export_category("Stats")
@export_range(1, 9999999, 1) var max_vitality : int
@export_range(1 , 999, 1) var strength : int
@export_range(1 , 999, 1) var speed : int
@export_range(1 , 999, 1) var endurance : int
@export_range(1 , 999, 1) var agility : int
@export_range(1 , 999, 1) var armor : int = 0
@export_range(1 , 999, 1) var spiritual_will: int
@export_range(1 , 999, 1) var spiritual_power: int
