extends CharacterBody2D
class_name Crawblin
@onready var floor_collision: CollisionShape2D = $FloorCollision
@onready var collision_shape_2d: CollisionShape2D = $CharacterBody2D/CollisionShape2D

func _physics_process(delta: float) -> void:
	move_and_slide()

#chatgbt how do i codce



func _on_area_2d_body_entered(body: Node2D) -> void:
	print(get_tree().get_nodes_in_group("Thrown"))
