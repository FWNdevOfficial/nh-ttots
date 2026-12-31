extends Control
@onready var menu_subothers := %SubOthers
@onready var menu_main := %menu_main
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hide()
	menu_main.hide()
	menu_subothers.hide()
func _process(delta: float) -> void:
	if Input.is_action_pressed("pause"):
		show()


func _on_btn_continue_pressed() -> void:
	hide()


func _on_btn_party_pressed() -> void:
	pass # Replace with function body.


func _on_btn_inventory_pressed() -> void:
	pass # Replace with function body.


func _on_btn_equipement_pressed() -> void:
	pass # Replace with function body.


func _on_btn_relations_pressed() -> void:
	pass # Replace with function body.


func _on_btn_others_pressed() -> void:
	menu_main.hide()
	menu_subothers.show()
