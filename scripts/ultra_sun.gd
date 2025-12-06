extends CharacterBody2D

@onready var reload_timer: Timer = $reload_timer
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var player: CharacterBody2D = $"../../player"
@onready var projectile_timer: Timer = $projectile_timer
@onready var sun_projectile = preload("res://scene/sun_projectile.tscn")
var is_fighting := false
var total_projectile := 0
var already_created := false
signal sun_hit

func _ready() -> void:
	sprite.frame == 0
	get_parent().get_parent().connect("start_attack", Callable(self, "on_start_attack"))

func _physics_process(delta: float) -> void:
	if is_fighting:
		var sun_target_range := 150
		var sun_current_range := player.global_position.x - global_position.x
		var sun_relative_y := player.global_position.y - global_position.y
		var player_current_position := player.global_position.x
		var sun_minimal_y := 150
		var sun_accel := 5
		
		if already_created == true:
			if abs(sun_current_range) > sun_target_range:
				var sun_target_position = lerp(global_position.x, player_current_position - sign(sun_current_range) * sun_target_range, delta * sun_accel)
				velocity.x = (sun_target_position - global_position.x) / delta
			else:
				velocity.x = 0
			
			if abs(sun_relative_y) > sun_minimal_y + 5.0:
				velocity.y = move_toward(velocity.y, 150.0 * sign(sun_relative_y), delta * sun_accel)
			else:
				velocity.y = move_toward(velocity.y, 0.0, delta * sun_accel)
			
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
			
		move_and_slide()	
			
# remove the projectile
func _on_projectile_timer_timeout() -> void:
	var projectile = sun_projectile.instantiate()
	projectile.global_position = global_position
	get_tree().current_scene.add_child(projectile)
	total_projectile += 1
	
	if total_projectile < 12:
		projectile_timer.start()
	else:
		reload_timer.start()
		total_projectile = 0

func _on_dead_zone_body_entered(body: Node2D) -> void:
	if already_created == true:
		if body.is_in_group("Player"):
			if is_fighting:
				emit_signal("sun_hit")

func _on_animated_sprite_2d_animation_finished() -> void:
	if sprite.animation == "created":
		if is_fighting:
			already_created = true
			sprite.play("idle")
			projectile_timer.start()

func _on_reload_timer_timeout() -> void:
	projectile_timer.start()

func on_start_attack():
	is_fighting = true
	already_created = true
	sprite.play("idle")
	projectile_timer.start()

func play_created():
	sprite.play("created")
