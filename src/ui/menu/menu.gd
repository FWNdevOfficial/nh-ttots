extends CanvasLayer


#{Declartions}------------------------------------------------------------------
@onready var menu_subothers := %SubOthers
@onready var menu_main := %menu_main
var is_cinematic : bool = false
var can_open_menu : bool = true
var is_menu_opened : bool = false
#{Signals}----------------------------------------------------------------------


#{_ready}-----------------------------------------------------------------------
func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	print(is_cinematic)
	print(can_open_menu)
	hide()
	menu_main.hide()
	menu_subothers.hide()
	menu_subothers.menu_subothers_back_requested.connect(_on_sub_others_back_request)

#{_process}---------------------------------------------------------------------
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("pause"):
		if is_cinematic or !can_open_menu:
			return
		if !is_menu_opened:
			show()
			menu_main.show()
			is_menu_opened = true
			get_tree().paused = true


#{buttons connectors}-----------------------------------------------------------
func _on_btn_continue_pressed() -> void:
	hide()
	menu_main.hide()
	menu_subothers.hide()
	is_menu_opened = false
	get_tree().paused = false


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
