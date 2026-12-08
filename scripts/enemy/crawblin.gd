extends CharacterBody2D
class_name Crawblin
@onready var floor_collision: CollisionShape2D = $FloorCollision

func _physics_process(delta: float) -> void:
	move_and_slide()
