extends CharacterBody2D

@export var max_speed: float
@export var acceleration: float

@onready var velocity_text: Label = $"Velocity Text"

func _physics_process(delta: float) -> void:

	# Get the input direction and handle the movement/deceleration.
	var direction := Input.get_vector("left", "right", "up", "down")
	if direction:
		velocity.x = move_toward(velocity.x, max_speed * direction.x, acceleration * delta)
		velocity.y = move_toward(velocity.y, max_speed * direction.y, acceleration * delta)
	else:
		velocity.x = move_toward(velocity.x, 0, acceleration * delta)
		velocity.y = move_toward(velocity.y, 0, acceleration * delta)
	move_and_slide()
	
	velocity_text.text = "Velocity: %s" % velocity
