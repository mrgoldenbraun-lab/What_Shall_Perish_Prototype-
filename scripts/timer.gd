extends CanvasLayer

@onready var time_label: Label = $Label
@onready var timer: Timer = $Timer
var time_left := 30
signal time_has_up

func _ready():
	timer.wait_time = 1.0
	timer.start()
	update_label()
	
func _on_timer_timeout() -> void:
	time_left += -1
	update_label()
	timer.start()
	
	if time_left <= 0:
		timer.stop()
		emit_signal("time_has_up")
		
func update_label():
	time_label.text = str(time_left)
