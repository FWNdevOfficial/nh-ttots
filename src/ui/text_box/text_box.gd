extends CanvasLayer


#{Declartions}------------------------------------------------------------------
@onready var label: RichTextLabel = %RichTextLabel
@onready var next_label: Label = %LabelAction
var _pages: PackedStringArray = []
var _page_index: int = 0
var _menu_was_allowed: bool = true

#{_ready}-----------------------------------------------------------------------
func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	hide()

#{show_text}--------------------------------------------------------------------
func show_text(id: String) -> void:
	if visible:
		return
	_pages.clear()
	var number := 1
	while true:
		var key := "%s_%d" % [id, number]
		var page := tr(key)
		if page == key:
			break
		_pages.append(page)
		number += 1

	if _pages.is_empty():
		push_warning("Aucun texte pour l'id : " + id)
		return

	_page_index = 0
	label.text = _pages[_page_index]
	_update_next_label()
	_menu_was_allowed = Menu.can_open_menu
	Menu.can_open_menu = false
	get_tree().paused = true
	show()

#{_input}-----------------------------------------------------------------------
func _input(event: InputEvent) -> void:
	if visible and event.is_action_pressed("interact"):
		get_viewport().set_input_as_handled()
		_next_page()

#{pages}------------------------------------------------------------------------
func _next_page() -> void:
	_page_index += 1
	if _page_index < _pages.size():
		label.text = _pages[_page_index]
		_update_next_label()
	else:
		_close()


func _update_next_label() -> void:
	var key_name := _get_key_name("interact")
	if _page_index < _pages.size() - 1:
		next_label.text = tr("text_box_next") + " (" + tr("text_box_press_key") + " " + key_name + ")"
	else:
		next_label.text = tr("text_box_close") + " (" + tr("text_box_press_key") + " " + key_name + ")"


#{key name}---------------------------------------------------------------------
# Relu à chaque appel pour suivre le remappage des touches.
func _get_key_name(action: StringName) -> String:
	for event in InputMap.action_get_events(action):
		var key_event := event as InputEventKey
		if key_event == null:
			continue
		var code := key_event.keycode
		if key_event.physical_keycode != KEY_NONE:
			code = DisplayServer.keyboard_get_keycode_from_physical(key_event.physical_keycode)
		return OS.get_keycode_string(code)
	return "?"


#{close}------------------------------------------------------------------------
func _close() -> void:
	hide()
	Menu.can_open_menu = _menu_was_allowed
	get_tree().paused = false
