extends Button
class_name Quit

## Drag a mini-game scene into this slot in the Inspector.
@export var target_scene: PackedScene

func _ready() -> void:
	pressed.connect(_on_pressed)

func _on_pressed() -> void:
	if target_scene == null:
		get_tree().quit(0)
