extends Node2D
@onready var player: CharacterBody2D = $player
@onready var balance_animation: AnimationPlayer = $balance_animation
@onready var ultra_sun: CharacterBody2D = $center_of_sun/ultra_sun
@onready var ultra_moon: CharacterBody2D = $center_of_moon/ultra_moon
@onready var player_camera: Camera2D = $player/Camera2D
var timer = preload("res://scene/timer.tscn").instantiate()
signal start_attack

func _ready() -> void:
	player.cannot_move_now()
	timer.connect("time_has_up", Callable(self, "on_time_has_up"))
func _on_transition_animation_finished(anim_name: StringName) -> void:
	balance_animation.play("creation_of_balance")

func _on_balance_animation_animation_finished(anim_name: StringName) -> void:
	player.can_move_now()
	ultra_sun.is_fighting = true
	emit_signal("start_attack")
	ultra_moon.is_fighting = true
	# add timer
	add_child(timer)
	
func on_time_has_up():
	var explosion_overlay = preload("res://scene/explosion_overlay.tscn")
	var explosion = explosion_overlay.instantiate()
	get_tree().paused = true
	player_camera.zoom = Vector2(4.0, 4.0)
	player.get_node("AnimatedSprite2D").play("perish")
	add_child(explosion)
	player.get_node("CollisionShape2D2").disabled = true
	explosion.connect("animation_ended", Callable(self, "on_explosion_ended"))
	
func on_explosion_ended():
	get_tree().change_scene_to_file("res://scene/ending2.tscn")
