extends Node2D
@onready var moon_boss: CharacterBody2D = $moon_boss
@onready var moon_clone: CharacterBody2D = $moon_clone
@onready var transition: AnimationPlayer = $transition
var moon_animation: Node2D
@onready var popup_panel: PopupPanel = $PopupPanel
@onready var clone_animation: AnimationPlayer = $AnimationPlayer
signal attack_start

func _ready() -> void:
	transition.play("transition")
	moon_boss.connect("moon_hit", Callable(self, "_on_moon_hit"))
	
func _on_transition_animation_finished(anim_name: StringName) -> void:
	clone_animation.play("clone")

func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	emit_signal("attack_start")

func _on_moon_hit():
	var explosion_overlay = preload("res://scene/explosion_overlay.tscn")
	var explosion = explosion_overlay.instantiate()
	add_child(explosion)
	explosion.connect("animation_ended", Callable(self, "on_explosion_ended"))
	
func on_explosion_ended():
	get_tree().change_scene_to_file("res://scene/ending1_moon.tscn")
