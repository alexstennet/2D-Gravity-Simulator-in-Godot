extends Node2D

const PLANET_SCENE = preload("res://planet.gd")

var gravitational_constant: float = 1.0

func _physics_process(delta: float) -> void:
	var planets = get_tree().get_nodes_in_group("planets")
	var accelerations: Array[Vector2] = []
	
	for planet_a: Planet in planets:
		var acceleration = Vector2.ZERO
		for planet_b: Planet in planets:
			if planet_a == planet_b:
				continue
				
			var direction = planet_b.global_position - planet_a.global_position
			acceleration += direction * gravitational_constant * planet_b.mass / direction.length()
			
		accelerations.append(acceleration)
		
	for i in range(accelerations.size()):
		var planet: Planet = planets[i]
		planet.velocity += accelerations[i] * delta
		planets[i].position += planet.velocity * delta

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed:
		if get_viewport().gui_get_hovered_control() != null:
			return
			
		if event.button_index == MOUSE_BUTTON_LEFT:
			var planet = PLANET_SCENE.new()
			planet.size = $HUD.size
			planet.mass = $HUD.mass
			planet.color = $HUD.color
			planet.add_to_group("planets")
			planet.position = get_global_mouse_position()
			call_deferred("add_child", planet)
			print("Clicked!")


func _on_hud_clear_game() -> void:
	var planets = get_tree().get_nodes_in_group("planets")
	for planet in planets:
		planet.queue_free()
