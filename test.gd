extends Node2D

@onready var player: CharacterBody2D = $".."

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	var mouse_pos: Vector2 = get_global_mouse_position()
	var angle: float = player.global_position.angle_to_point(mouse_pos)
	var point_x: float = 70 * cos(angle)
	var point_y: float = 70 * sin(angle)
	var point_towards: Vector2 = Vector2(point_x, point_y)
	position = point_towards
	
