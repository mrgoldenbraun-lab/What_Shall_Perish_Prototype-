extends Sun

func _ready() -> void:
	super()
	already_created = true
	get_parent().connect("attack_start", Callable(self, "_on_start_attack"))

func _on_start_attack():
	is_fighting = true
	sprite.play("idle")
	projectile_timer.start()
