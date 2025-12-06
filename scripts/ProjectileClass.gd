extends Area2D
class_name Projectile

var target: Node = null

func _on_body_entered(body: Node2D) -> void:
	body.queue_free()

func _ready() -> void:
	var player = get_tree().get_nodes_in_group("Player")
	if player.size() > 0:
		target = player[0]
		print("player found")
