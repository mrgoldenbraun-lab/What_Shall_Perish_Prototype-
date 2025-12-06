extends Area2D

const SPEED := 300
var target: Node2D = null
var target_position: Vector2
var velocity: Vector2
@onready var duration: Timer = $duration
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
func _ready() -> void:
	duration.start()
	var player = get_tree().get_nodes_in_group("Player")
	if player.size() > 0:
		target = player[0]
	else:
		queue_free() # delete the thing when can't detect the player
	target_position = target.position
	velocity = target_position - global_position
	rotation = velocity.angle() - deg_to_rad(180)

func _physics_process(delta: float) -> void:
	
	if target != null:	
		position += velocity.normalized() * SPEED * delta

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		get_tree().reload_current_scene()
	else:
		pass
		
func _on_duration_timeout() -> void:
	queue_free()
	
