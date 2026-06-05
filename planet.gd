extends Area2D
class_name Planet

@export var size: float = 20
@export var mass: float = 1000
@export var velocity: Vector2 = Vector2.ZERO
@export var color: Color = Color.WHITE

func _ready() -> void:
	var collision_shape = CollisionShape2D.new()
	collision_shape.shape = CircleShape2D.new()
	collision_shape.shape.radius = size
	add_child(collision_shape)
	self.input_event.connect(_on_input_event)

func _draw() -> void:
	draw_circle(Vector2(0,0), size, color, true)

func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.pressed:
		if event.button_index == MOUSE_BUTTON_RIGHT:
			queue_free()
