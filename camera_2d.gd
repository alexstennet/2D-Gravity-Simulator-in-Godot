extends Camera2D

@export var zoom_speed = 0.1
var max_zoom = 10
var min_zoom = 0.1

var dragging: bool = false
var initial_mouse_location: Vector2 = Vector2.ZERO
var initial_camera_position: Vector2 = Vector2.ZERO
var drag_factor = 1

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		var target_zoom = zoom.x
		if event.button_index == MOUSE_BUTTON_WHEEL_UP:
			target_zoom += zoom_speed
		elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			target_zoom -= zoom_speed
			
		target_zoom = clamp(target_zoom, min_zoom, max_zoom)
		var factor = zoom.x / target_zoom
		zoom = Vector2(target_zoom, target_zoom)
		
		var offset_diff = get_global_mouse_position() - global_position
		global_position += offset_diff - (offset_diff * factor)
		
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_MIDDLE:
			if event.is_pressed():
				dragging = true
				initial_mouse_location = get_global_mouse_position()
				initial_camera_position = position
			elif event.is_released():
				dragging = false
				
	if event is InputEventMouseMotion and dragging:
		position = initial_camera_position - (get_global_mouse_position() - initial_mouse_location) * drag_factor
