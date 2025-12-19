extends Control

signal selected(b: BuildingType)

@export var buildings : Array[BuildingType] = []:
	get:
		return buildings
	set(b):
		buildings = b
		if is_node_ready():
			deselect()
			_buttons.clear()
			for c in $VBoxContainer.get_children():
				c.queue_free()
			_create_buttons()

func deselect() -> void:
	if _selected_button:
		_selected_button.set_pressed_no_signal(false)
		_selected_button = null
		selected.emit(null)


var _button_scene := preload("res://build_button.tscn")
var _buttons : Array = []
var _selected_button: Control

func _ready() -> void:
	_create_buttons()

func _create_buttons():
	for b in buildings:
		var button := _button_scene.instantiate()
		button.building = b
		button.pressed.connect(_on_button_pressed.bind(button))
		_buttons.append(button)
		$VBoxContainer.add_child(button)

func _on_button_pressed(button) -> void:
	for b in _buttons:
		if b != button:
			b.set_pressed_no_signal(false)
	if button.button_pressed:
		_selected_button = button
		selected.emit(button.building)
	else:
		_selected_button = null
		selected.emit(null)
