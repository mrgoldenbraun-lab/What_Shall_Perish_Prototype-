extends PopupPanel
var perish_node_path: NodePath
var exist_node_path: NodePath
signal exist_button_pressed

func _ready() -> void:
	hide()

func _on_exit_button_down() -> void:
	get_tree().paused = false
	hide()

func show_popup(target1: NodePath, target2: NodePath):
	show()
	exist_node_path = target1
	perish_node_path = target2
	get_tree().paused = true
	popup_centered()

func _on_exist_button_up() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file(exist_node_path)
	emit_signal("exist_button_pressed")
	hide()

func _on_perish_button_up() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file(perish_node_path)
	hide()
