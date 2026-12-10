extends StaticBody2D
@onready var collision_shape_2d: CollisionShape2D = $"../CollisionShape2D"



func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("Thrown"):
		print("hi my name is casey")
