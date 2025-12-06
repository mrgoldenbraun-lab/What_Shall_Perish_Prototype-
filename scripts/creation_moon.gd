extends Node2D

@onready var moon: CharacterBody2D = $moon
@onready var transition: AnimationPlayer = $transition
var moon_animation: Node2D
@onready var popup_panel: PopupPanel = $PopupPanel

func _ready() -> void:
	transition.play("transition")
	moon_animation = moon.get_node("created")
	moon.connect("moon_hit", Callable(self, "_on_moon_hit"))
	popup_panel.connect("exist_button_pressed", Callable(self, "on_exist_button_pressed"))
	
func _on_transition_animation_finished(anim_name: StringName) -> void:
	moon_animation.play("created")
	moon.is_fighting = true

func _on_moon_hit():
	popup_panel.show_popup("res://scene/who_shall_perish.tscn", "res://scene/moon_shall_perish.tscn")
	
func on_exist_button_pressed():
	pass
