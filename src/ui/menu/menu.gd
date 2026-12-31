extends CanvasLayer


#{Declartions}------------------------------------------------------------------
@onready var menu_subothers := %SubOthers
@onready var menu_main := %menu_main
var is_cinematic : bool = false
var can_open_menu : bool = true

#{Signals}----------------------------------------------------------------------


#{_ready}-----------------------------------------------------------------------
func _ready() -> void:
	print(is_cinematic)
	print(can_open_menu)
	hide()
	menu_main.hide()
	menu_subothers.hide()
	menu_subothers.menu_subothers_back_requested.connect(_on_sub_others_back_request)

#{_process}---------------------------------------------------------------------
func _process(delta: float) -> void:
	if !is_cinematic and can_open_menu:
		if Input.is_action_pressed("pause"):
			show()
			menu_main.show()
			print("menu opened")
	else:
		print("menu cannot open")

#{buttons connectors}-----------------------------------------------------------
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
	
func _on_sub_others_back_request() -> void:
	menu_subothers.hide()
	menu_main.show()
