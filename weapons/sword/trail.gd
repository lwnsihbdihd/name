extends Line2D

@export var follow: Marker2D
@export var max_length: int
@export var min_point_distance: float = 2.0

var _was_tracking := false

func _ready() -> void:
	global_transform = Transform2D.IDENTITY
	clear_points()

func _process(_delta: float) -> void:
	var can_track: bool = follow != null and is_inside_tree() and is_visible_in_tree()
	if not can_track:
		if _was_tracking:
			clear_points()
			_was_tracking = false
		return
	
	var tip_pos: Vector2 = follow.global_position

	if not _was_tracking:
		clear_points()
		add_point(tip_pos)
		_was_tracking = true
		return

	var last_point: Vector2 = points[points.size() - 1]
	if last_point.distance_to(tip_pos) >= min_point_distance:
		add_point(tip_pos)
		while points.size() > max_length:
			remove_point(0)
