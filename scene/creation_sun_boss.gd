extends Node2D
@onready var sun_boss: CharacterBody2D = $sun_boss
@onready var sun_clone = preload("res://scene/sun_clone.tscn")
@onready var sun_clone_animation: AnimationPlayer = $AnimationPlayer
signal attack_start

func _ready() -> void:
	sun_boss.connect("sun_hit", Callable(self, "_on_sun_hit"))

func _on_transition_animation_finished(_anim_name: StringName) -> void:
	sun_clone_animation.play("clone")

func _on_animation_player_animation_finished(_anim_name: StringName) -> void:
	emit_signal("attack_start")
	sun_clone.connect("sun_hit", Callable(self, "_on_sun_clone_hit"))
	
func _on_sun_hit():
	show_explosion()
	
func _on_sun_clone_hit():
	sun_clone.queue_free()
	
func show_explosion():
	var explosion_overlay = preload("res://scene/explosion_overlay.tscn")
	var explosion = explosion_overlay.instantiate()
	add_child(explosion)
	explosion.connect("animation_ended", Callable(self, "on_explosion_ended"))
	
func on_explosion_ended():
	get_tree().change_scene_to_file("res://scene/ending1_sun.tscn")
