extends Control

func _on_new_world_button_up() -> void:
	get_tree().change_scene_to_file("res://scene/opening.tscn")

func _on_exit_button_up() -> void:
	get_tree().quit()
