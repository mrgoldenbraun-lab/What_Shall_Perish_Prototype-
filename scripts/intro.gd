extends Node2D
@onready var player: CharacterBody2D = $player
@onready var zoom_animation: AnimationPlayer = $player/zoom_animation
@onready var sun: CharacterBody2D = $sun
@onready var moon: CharacterBody2D = $moon
@onready var creation_animation: AnimationPlayer = $start_area/AnimationPlayer

@onready var sun_area: Area2D = $sun/sun_area
@onready var popup_panel_sun: PopupPanel = $sun/Popup_panel_sun
@onready var moon_area: Area2D = $moon/moon_area
@onready var popup_panel_moon: PopupPanel = $moon/Popup_panel_moon

var player_sprite: AnimatedSprite2D
var sun_sprite: AnimatedSprite2D
var moon_sprite: AnimatedSprite2D


func _ready() -> void:
	player.cannot_move_now()
	player_sprite = player.get_node("AnimatedSprite2D")
	sun_sprite = sun.get_node("AnimatedSprite2D")
	moon_sprite= moon.get_node("created")
	popup_panel_moon.connect("exist_button_pressed", Callable(self, "on_exist_button_pressed"))
	popup_panel_sun.connect("exist_button_pressed", Callable(self, "on_exist_button_pressed"))
	
func _on_transition_animation_finished(anim_name: StringName) -> void:
	zoom_animation.play("zoom_animation")
	player.visible = true
	player_sprite.play("creation")

func _on_start_area_body_exited(body: Node2D) -> void:
	if body.is_in_group("Player"):
		creation_animation.play("the_creation")
		
func sun_animation():
	sun_sprite.play("created_dramatic")

func moon_animation():
	moon_sprite.play("created_dramatic")

func _on_sun_area_body_entered(body: Node2D) -> void:
	popup_panel_sun.show_popup("null", "res://scene/creation_sun.tscn")

func _on_moon_area_body_entered(body: Node2D) -> void:
	popup_panel_moon.show_popup("null", "res://scene/creation_moon.tscn")

func on_exist_button_pressed():
	var warning_scene = preload("res://scene/warning.tscn")
	var warning = warning_scene.instantiate()
	add_child(warning)
