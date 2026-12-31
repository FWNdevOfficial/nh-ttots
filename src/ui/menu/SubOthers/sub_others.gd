extends CanvasLayer

#{Signals}----------------------------------------------------------------------
signal menu_subothers_back_requested

#{_ready}-----------------------------------------------------------------------
func _ready() -> void:
	pass # Replace with function body.



#{buttons connectors}-----------------------------------------------------------

func _on_btn_back_to_game_pressed() -> void:
	menu_subothers_back_requested.emit()


func _on_btn_options_pressed() -> void:
	pass # Replace with function body.


func _on_btn_exit_pressed() -> void:
	pass # Replace with function body.
