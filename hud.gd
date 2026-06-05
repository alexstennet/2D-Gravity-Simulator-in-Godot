extends CanvasLayer

@export var size: float = 20
@export var mass: float = 1000
@export var color: Color = Color.WHITE

signal clear_game

func _on_size_slider_value_changed(value: float) -> void:
	$SizeValue.text = str(value)
	size = value


func _on_mass_slider_value_changed(value: float) -> void:
	$MassValue.text = str(value)
	mass = value


func _on_color_picker_color_changed(color: Color) -> void:
	self.color = color


func _on_clear_button_pressed() -> void:
	emit_signal("clear_game")
