extends CanvasLayer
@onready var explosion_animation: AnimationPlayer = $AnimationPlayer
@onready var timer: Timer = $Timer
signal animation_ended

func _ready() -> void:
	get_tree().paused = true
	timer.start()

func _on_timer_timeout() -> void:
	explosion_animation.play("explosion")

func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	get_tree().paused = false
	emit_signal("animation_ended")
