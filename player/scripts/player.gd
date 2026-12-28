extends CharacterBody2D

@export_category("Movement")
@export_group("Walking")
@export var max_speed: float
@export var acceleration: float
@export var decceleration: float

@export_group("Dash")
@export var dash_speed: float
@export var dash_cooldown: float
@export var dash_duration: float

@export_category("Attacking")
@export_group("Melee")
@export var attack_speed: float
@export var attack_damage: float 

@onready var velocity_text: Label = $"Debug Text/Velocity Text"
@onready var direction_text: Label = $"Debug Text/Direction Text"

@onready var dash: Node2D = $Dash


var can_move: bool = true
var alive: bool = true

var direction: Vector2
func _physics_process(delta: float) -> void:
	if !alive:
		return
	
	if can_move:
		# Get the input direction and handle the movement/deceleration.
		direction = Input.get_vector("left", "right", "up", "down")
		if direction:
			velocity.x = move_toward(velocity.x, max_speed * direction.x, acceleration * delta)
			velocity.y = move_toward(velocity.y, max_speed * direction.y, acceleration * delta)
		else:
			velocity.x = move_toward(velocity.x, 0, decceleration * delta)
			velocity.y = move_toward(velocity.y, 0, decceleration * delta)
		move_and_slide()
		
		velocity_text.text = "Velocity: %s" % velocity.snappedf(0.01)
		direction_text.text = "Direction: %s" % direction.snappedf(0.01)
