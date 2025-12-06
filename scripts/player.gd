extends CharacterBody2D

@onready var sprite_animation: AnimatedSprite2D = %AnimatedSprite2D
@export var SPEED := 150
@export var upper_limit := -82
@export var lower_limit := 82
@export var left_limit := -152
var already_created := false
var can_move := true
const ACCELERATION := 8


func get_input() -> Vector2:
	var input = Vector2.ZERO
	input.x = Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left")
	input.y = Input.get_action_strength("ui_down") - Input.get_action_strength("ui_up")
	return input.normalized()

func _physics_process(delta: float) -> void:
	# handle maps
	global_position.y = clamp(global_position.y, upper_limit, lower_limit)
	global_position.x = max(global_position.x, left_limit)
	
	if can_move and sprite_animation.animation == "default":
		# handle movement
		var direction = get_input()			
		velocity = velocity.lerp(direction * SPEED, delta * ACCELERATION)
		move_and_slide()

func _on_animated_sprite_2d_animation_finished() -> void:
	if sprite_animation.animation == "creation":
		sprite_animation.play("default")
		can_move_now()

func can_move_now():
	can_move = true
	
func cannot_move_now():
	can_move = false
