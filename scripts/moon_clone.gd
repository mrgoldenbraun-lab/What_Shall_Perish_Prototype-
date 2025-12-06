extends CharacterBody2D

@onready var dead_zone: Area2D = $beam/dead_zone
@onready var created: AnimatedSprite2D = $created
@onready var beam: AnimatedSprite2D = $beam
@onready var player: CharacterBody2D = $"../player"
@onready var beam_area: AnimationPlayer = $beam/AnimationPlayer
@onready var timer_to_move: Timer = $timer_to_move
var is_fighting := false
var target: Node2D = null
var target_position: Vector2
var already_created := true
var random_movement : Vector2
signal moon_hit

func _ready() -> void:
	beam.frame == 0
	beam_area.play("RESET")
	get_parent().connect("attack_start", Callable(self, "_on_start_attack"))

func _physics_process(delta: float) -> void:
	if is_fighting:
		var moon_target_x := 150.0
		var moon_minimal_y := 60.0
		var moon_relative_x: float = player.global_position.x - global_position.x
		var moon_relative_y: float = player.global_position.y - global_position.y
		var moon_accel := 50.0
		var shooting_beam := false
		var rotating_speed := 50
		
		if is_fighting:
			if already_created == true:
				# tracking to player movement
				if abs(moon_relative_x) > moon_target_x + 5.0:		
					velocity.x = move_toward(velocity.x, 150.0 * sign(moon_relative_x) , delta * moon_accel)
				else:
					velocity.x = move_toward(velocity.x, 0.0, delta * moon_accel)

				if abs(moon_relative_y) > moon_minimal_y + 5.0:
					velocity.y = move_toward(velocity.y, 150.0 * sign(moon_relative_y), delta * moon_accel)
				else:
					velocity.y = move_toward(velocity.y, 0.0, delta * moon_accel)
				move_and_slide()
			
				# avoiding too close with another creation
				var creations = get_tree().get_nodes_in_group("Creation")
				var minimal_distance := 100
				for creation in creations:
					if creation is CharacterBody2D:
						if creation == self:
							continue			
						var offset = position - creation.position
						var distance = offset.length()
						if distance < minimal_distance:
							var push_direction = offset.normalized()
							position += (push_direction) 
							
				
				# detecting shooting state
				if beam.frame >= 17 and beam.frame <= 33:
					shooting_beam = true
			
				# player rotation tracking
				var players = get_tree().get_nodes_in_group("Player")
				var direction: Vector2
				if players.size() > 0:
					target = players[0]
					target_position = target.position
					direction = target_position - global_position
					if shooting_beam == true:
						rotation = lerp_angle(rotation, direction.angle() - deg_to_rad(180), delta * 1)
					else:
						rotation = lerp_angle(rotation, direction.angle() - deg_to_rad(180), delta * rotating_speed)
			
			# beam automation
				if abs(moon_relative_x) < 170: # beam range = +-176px
					beam.visible = true
					beam.play("default")
					beam_area.play("beam_2")
					created.visible = false
				
				var angle = randf_range(0, TAU)
				var push_direction = Vector2(cos(angle), sin(angle))
				position += push_direction * 2		

func _on_created_animation_finished() -> void:
	already_created = true
	
func _on_beam_area_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		get_tree().reload_current_scene()
		
func _on_beam_frame_changed() -> void:
	if beam.frame == 0:
		beam_area.play("beam_2")

func _on_dead_zone_body_entered(body: Node2D) -> void:
	if already_created == true:
		if body.is_in_group("Player"):
			if is_fighting:
				queue_free()

func _on_start_attack():
	is_fighting = true
