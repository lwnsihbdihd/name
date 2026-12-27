extends Node2D

@export var attack_damage: float
@export var attack_CD: float
@export var reset_CD: float
@export var has_projectile: bool
@export var projectile: PackedScene

@onready var player: CharacterBody2D = $".."
@onready var animation: AnimationPlayer = $Body/AnimationPlayer
@onready var reset_timer: Timer = $"Attack Reset"
@onready var cd_timer: Timer = $"Attack CD"
@onready var attack_cd_text: Label = $"../Debug Text/Attack CD Text"
@onready var attack_reset_text: Label = $"../Debug Text/Attack Reset Text"

var wait: bool = false
var duration: float = 0.2
var combo: int = 1
var can_attack: bool = true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if wait:
		return
	var mouse_pos: Vector2 = get_global_mouse_position()
	var angle: float = player.global_position.angle_to_point(mouse_pos)
	var x: float = 35 * cos(angle)
	var y: float = 35 * sin(angle)
	var point_x: float = 70 * cos(angle)
	var point_y: float = 70 * sin(angle)
	var point_towards: Vector2 = Vector2(point_x, point_y) + player.global_position
	var pos: Vector2 = Vector2(x, y) + player.global_position
	if position.distance_to(pos) < 50:
		look_at(point_towards)
		global_rotation_degrees += 90
		animation.play("idle", 1)
		duration = 0.5
	else:
		look_at(pos)
		animation.play("follow", 1)
		duration = 0.4
	var tween = get_tree().create_tween()
	tween.tween_property(self, "position", pos, duration)
	
	if Input.is_action_pressed("attack") and animation.current_animation == "idle" and can_attack:
		attack()
	
	attack_cd_text.text = "Attack CD: %0.2f" % cd_timer.time_left
	attack_reset_text.text = "Attack Reset: %0.2f" %reset_timer.time_left

func attack() -> void:
	wait = true
	reset_timer.stop()
	reset_timer.start(reset_CD)
	match combo:
		1:
			combo = 2
			animation.play("attack1", 1)
		2:
			combo = 1
			animation.play("attack2", 1)
		3:
			combo = 1


func _on_animation_finished(anim_name: StringName) -> void:
	if anim_name == "attack1" or anim_name == "attack2":
		wait = false
		cd_timer.start(attack_CD)
		can_attack = false

func _on_cd_timeout() -> void:
	can_attack = true

func _on_reset_timeout() -> void:
	combo = 1
