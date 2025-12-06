extends Node2D
@onready var sun: CharacterBody2D = $sun
@onready var transition: AnimationPlayer = $transition
@onready var popup_panel: PopupPanel = $PopupPanel

func _ready() -> void:
	sun.connect("sun_hit", Callable(self, "_on_sun_hit"))
	popup_panel.connect("exist_button_pressed", Callable(self, "on_exist_button_pressed"))
	
func _on_transition_animation_finished(anim_name: StringName) -> void:
	sun.get_node("AnimatedSprite2D").play("created")
	sun.is_fighting = true

func _on_sun_hit():
	popup_panel.show_popup("res://scene/who_shall_perish.tscn", "res://scene/sun_shall_perish.tscn")

func on_exist_button_pressed():
	pass
