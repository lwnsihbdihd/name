extends Node2D

@onready var player := get_parent()
@onready var max_cd: float = player.dash_cooldown
@onready var max_duration: float = player.dash_duration
@onready var speed: float = player.dash_speed

@onready var dash_cd_text: Label = $"../Debug Text/Dash CD Text"
@onready var max_x_text: Label = $"../Debug Text/Max X Text"
@onready var max_y_text: Label = $"../Debug Text/Max Y Text"


var dashed: bool = false
var can_dash: bool = true
var current_dur: float = 0
var current_cd: float = 0

var max_v_x: float = -INF
var max_v_y: float = -INF
var v_x: Array = []
var v_y: Array = []

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var dir = player.direction
	
	if Input.is_action_pressed("dash") and can_dash and current_cd <= 0:
		dashed = true
		can_dash = false
		current_cd = max_cd
		current_dur = max_duration
	if dir and dashed and current_dur > 0:
		if dir:
			if dir.x < 0:
				dir.x = -1
			elif dir.x > 0:
				dir.x = 1
			if dir.y < 0:
				dir.y = -1
			elif dir.y > 0:
				dir.y = 1
		else:
			dir = Vector2.ZERO
		player.velocity += speed * dir
		if current_dur > 0:
			current_dur -= delta
		
		max_v_x = -INF
		max_v_y = -INF
		v_x.append(player.velocity.x)
		v_y.append(player.velocity.y)
	if current_dur <= 0:
		dashed = false
		if current_cd > 0:
			current_cd -= delta
	if current_cd <= 0:
		can_dash = true
	
	
	for v in v_x:
		if abs(v) > max_v_x:
			max_v_x = v
	for v in v_y:
		if abs(v) > max_v_y:
			max_v_y = v
	max_x_text.text = "Max X Velocity: %0.2f" % max_v_x
	max_y_text.text = "Max Y Velocity: %0.2f" % max_v_y
	dash_cd_text.text = "Dash CD: %0.2f" % current_cd
	v_x.clear()
	v_y.clear()
