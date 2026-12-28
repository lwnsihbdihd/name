extends Node2D

# default values for the weapon
# if applicable, player stats will be taken into account
@export var attack_damage: float
@export var attack_cd: float # time between attack animations
@export var reset_cd: float # time it takes for combo to reset
@export var swing_speed: float # player attack speed will affect this
@export var push_velocity: float # the speed at which the player will be pushed when attacking

@onready var player: CharacterBody2D = $".."
@onready var animation: AnimationPlayer = $Body/AnimationPlayer
@onready var attack_cd_text: Label = $"../Debug Text/Attack CD Text"
@onready var attack_reset_text: Label = $"../Debug Text/Attack Reset Text"
@onready var reset_timer: float = reset_cd
@onready var cd_timer: float = attack_cd

var wait: bool = false
var combo: int = 1
var can_attack: bool = true
var run_cd: bool = false
var run_reset: bool = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if wait:
		return
	var mouse_pos: Vector2 = get_global_mouse_position()
	var angle: float = player.global_position.angle_to_point(mouse_pos)
	var x: float = 35 * cos(angle)
	var y: float = 35 * sin(angle)
	var point_x: float = 70 * cos(angle)
	var point_y: float = 70 * sin(angle)
	var point_towards: Vector2 = Vector2(point_x, point_y) + player.position
	var pos: Vector2 = Vector2(x, y)
	look_at(point_towards)
	animation.play("idle", 1)
	
	var tween = get_tree().create_tween()
	tween.tween_property(self, "position", pos, 0.4)
	
	if reset_timer > 0 and run_reset:
		reset_timer -= delta
	if reset_timer <= 0:
		combo = 1
		run_reset = false
	if cd_timer > 0 and run_cd:
		cd_timer -= delta
	if cd_timer <= 0:
		can_attack = true
		run_cd = false
	
	if Input.is_action_pressed("attack") and animation.current_animation == "idle" and can_attack:
		attack(mouse_pos)
	
	attack_cd_text.text = "Attack CD: %0.2f" % cd_timer
	attack_reset_text.text = "Attack Reset: %0.2f" %reset_timer

func attack(mouse_pos: Vector2) -> void:
	wait = true
	reset_timer = reset_cd
	run_reset = true
	match combo:
		1:
			combo = 2
			animation.speed_scale = swing_speed
			animation.play("attack1", 1)
		2:
			combo = 1
			animation.speed_scale = swing_speed + 0.15
			animation.play("attack2", 1)
	player.velocity += push_velocity * (player.position.direction_to(mouse_pos))


func _on_animation_finished(anim_name: StringName) -> void:
	if anim_name == "attack1" or anim_name == "attack2":
		wait = false
		cd_timer = attack_cd
		run_cd = true
		can_attack = false
		animation.speed_scale = 1
